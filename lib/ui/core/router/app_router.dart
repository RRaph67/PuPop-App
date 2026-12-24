// GoRouter setup (Batch 3): routes auth + shell navigasi 4 tab.
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/core/widgets/pupop_bottom_nav.dart';
import 'package:pupop/ui/features/auth/splash_view.dart';
import 'package:pupop/ui/features/auth/onboarding_view.dart';
import 'package:pupop/ui/features/auth/login_view.dart';
import 'package:pupop/ui/features/auth/register_view.dart';
import 'package:pupop/ui/features/auth/forgot_password_view.dart';
import 'package:pupop/ui/features/home/home_view.dart';
import 'package:pupop/ui/features/home/notifications_view.dart';
import 'package:pupop/ui/features/home/impact_analysis_view.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_view.dart';
import 'package:pupop/ui/features/setor_popok/pilih_mitra_view.dart';
import 'package:pupop/ui/features/setor_popok/detail_mitra_view.dart';
import 'package:pupop/ui/features/setor_popok/tiket_setor_view.dart';
import 'package:pupop/ui/features/setor_popok/bukti_setor_view.dart';
import 'package:pupop/ui/features/penukaran/penukaran_view.dart';
import 'package:pupop/ui/features/penukaran/detail_produk_view.dart';
import 'package:pupop/ui/features/penukaran/keranjang_view.dart';
import 'package:pupop/ui/features/penukaran/bayar_tagihan_view.dart';
import 'package:pupop/ui/features/penukaran/sukses_toko_view.dart';
import 'package:pupop/ui/features/penukaran/sukses_pembayaran_view.dart';
import 'package:pupop/ui/features/penukaran/pesanan_saya_view.dart';
import 'package:pupop/ui/features/penukaran/rincian_pesanan_view.dart';
import 'package:pupop/ui/features/riwayat/riwayat_setor_view.dart';
import 'package:pupop/ui/features/riwayat/detail_transaksi_view.dart';
import 'package:pupop/ui/features/profile/profile_view.dart';
import 'package:pupop/ui/features/profile/edit_profile_view.dart';
import 'package:pupop/ui/features/profile/edit_alamat_view.dart';
import 'package:pupop/ui/features/profile/faq_view.dart';
import 'package:pupop/ui/features/mitra/mitra_home_view.dart';
import 'package:pupop/ui/features/mitra/mitra_scan_view.dart';
import 'package:pupop/ui/features/mitra/mitra_verifikasi_view.dart';
import 'package:pupop/ui/features/mitra/mitra_detail_transaksi_view.dart';
import 'package:pupop/data/repositories/app_repositories.dart';
// ignore: always_use_package_imports
import 'package:pupop/domain/repositories/auth_repository.dart';

final pupopRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => SplashView(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => OnboardingView(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginView(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => RegisterView(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => ForgotPasswordView(),
    ),
    // Shell navigasi utama: Beranda, Tukar, Riwayat, Profil.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: PupopBottomNav(
          currentIndex: navigationShell.currentIndex,
          onTap: (int index) => navigationShell.goBranch(index),
        ),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => HomeView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/penukaran',
              builder: (context, state) => const PenukaranView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/riwayat-setor',
              builder: (context, state) => const RiwayatSetorView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileView(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => NotificationsView(),
    ),
    GoRoute(
      path: '/impact-analysis',
      builder: (context, state) => ImpactAnalysisView(),
    ),
    GoRoute(
      path: '/setor-popok',
      builder: (context, state) => const SetorPopokView(),
    ),
    GoRoute(
      path: '/pilih-mitra',
      builder: (context, state) => const PilihMitraView(),
    ),
    GoRoute(
      path: '/detail-mitra/:mitraId',
      builder: (context, state) => DetailMitraView(
        mitraId: state.pathParameters['mitraId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/tiket-setor/:ticketId',
      builder: (context, state) => TiketSetorView(
        ticketId: state.pathParameters['ticketId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/bukti-setor',
      builder: (context, state) => const BuktiSetorView(),
    ),
    GoRoute(
      path: '/detail-produk/:productId',
      builder: (context, state) => DetailProdukView(
        productId: state.pathParameters['productId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/keranjang',
      builder: (context, state) => const KeranjangView(),
    ),
    GoRoute(
      path: '/bayar-tagihan',
      builder: (context, state) => const BayarTagihanView(),
    ),
    GoRoute(
      path: '/sukses-toko',
      builder: (context, state) => const SuksesTokoView(),
    ),
    GoRoute(
      path: '/sukses-pembayaran',
      builder: (context, state) => const SuksesPembayaranView(),
    ),
    GoRoute(
      path: '/pesanan-saya',
      builder: (context, state) => const PesananSayaView(),
    ),
    GoRoute(
      path: '/rincian-pesanan/:orderId',
      builder: (context, state) => RincianPesananView(
        orderId: state.pathParameters['orderId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/detail-transaksi/:id',
      builder: (context, state) => DetailTransaksiView(
        transactionId: state.pathParameters['id'] ?? '',
      ),
    ),
    // Rute Mitra (Batch 5): guard sesi sederhana via hasSessionProvider.
    GoRoute(
      path: '/mitra',
      builder: (context, state) => const MitraSessionGuard(child: MitraHomeView()),
    ),
    GoRoute(
      path: '/mitra/scan-qr',
      builder: (context, state) => const MitraSessionGuard(child: MitraScanView()),
    ),
    GoRoute(
      path: '/mitra/verifikasi-setor',
      builder: (context, state) => const MitraSessionGuard(child: MitraVerifikasiSetorView()),
    ),
    GoRoute(
      path: '/detail-transaksi-mitra/:orderId',
      builder: (context, state) => MitraSessionGuard(
        child: MitraDetailTransaksiView(
          orderId: state.pathParameters['orderId'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: '/edit-profile',
      builder: (context, state) => const EditProfileView(),
    ),
    GoRoute(
      path: '/edit-alamat',
      builder: (context, state) => const EditAlamatView(),
    ),
    GoRoute(
      path: '/faq',
      builder: (context, state) => const FaqView(),
    ),
  ],
);

// Guard sederhana rute Mitra: tanpa sesi, tampilkan layar login.
class MitraSessionGuard extends ConsumerWidget {
  const MitraSessionGuard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AuthRepository authRepository = ref.watch(authRepositoryProvider);
    if (!authRepository.hasSession || authRepository.role != 'mitra') {
      return const LoginView();
    }
    return child;
  }
}
