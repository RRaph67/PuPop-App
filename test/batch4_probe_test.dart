// Batch 4 smoke probe: Profile, Mitra, Auth across mobile + tablet viewports.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/profile/edit_profile_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/profile/edit_alamat_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/profile/faq_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/mitra/mitra_home_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/mitra/mitra_verifikasi_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/mitra/mitra_detail_transaksi_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/mitra/mitra_scan_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/auth/splash_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/auth/onboarding_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/auth/login_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/auth/register_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/auth/forgot_password_view.dart';

void main() {
  final List<Size> viewports = <Size>[
    const Size(360, 640),
    const Size(430, 932),
    const Size(768, 1024),
    const Size(1024, 768),
  ];

  final List<Widget Function()> views = <Widget Function()>[
    () => const EditProfileView(),
    () => const EditAlamatView(),
    () => const FaqView(),
    () => const MitraHomeView(),
    () => const MitraVerifikasiSetorView(),
    () => const MitraDetailTransaksiView(orderId: 'order-9'),
    () => const MitraScanView(),
    () => const SplashView(),
    () => const OnboardingView(),
    () => const LoginView(),
    () => const RegisterView(),
    () => const ForgotPasswordView(),
  ];

  for (final Size size in viewports) {
    for (final Widget Function() view in views) {
      testWidgets(
        'render ${view().runtimeType} @ ${size.width.toInt()}x${size.height.toInt()}',
        (WidgetTester tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          await tester.pumpWidget(
            ProviderScope(child: MaterialApp(home: view())),
          );
          await tester.pumpAndSettle(const Duration(milliseconds: 100));
        },
      );
    }
  }
}
