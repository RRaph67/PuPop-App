import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pupop/ui/features/home/home_view.dart';
import 'package:pupop/ui/features/home/impact_analysis_view.dart';
import 'package:pupop/ui/features/penukaran/penukaran_view.dart';
import 'package:pupop/ui/features/riwayat/riwayat_setor_view.dart';
import 'package:pupop/ui/features/profile/profile_view.dart';
import 'package:pupop/ui/features/setor_popok/setor_popok_view.dart';
import 'package:pupop/ui/features/setor_popok/tiket_setor_view.dart';
import 'package:pupop/ui/features/setor_popok/bukti_setor_view.dart';
import 'package:pupop/ui/features/setor_popok/detail_mitra_view.dart';
import 'package:pupop/ui/features/mitra/mitra_detail_transaksi_view.dart';
import 'package:pupop/ui/features/penukaran/detail_produk_view.dart';
import 'package:pupop/ui/features/penukaran/rincian_pesanan_view.dart';
import 'package:pupop/ui/features/penukaran/pesanan_saya_view.dart';
import 'package:pupop/ui/features/penukaran/bayar_tagihan_view.dart';

void _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(ProviderScope(child: MaterialApp(home: child)));
  await tester.pumpAndSettle(const Duration(milliseconds: 100));
}

void main() {
  testWidgets('probe home_view', (tester) async => _pump(tester, const HomeView()));
  testWidgets('probe impact_analysis_view', (tester) async => _pump(tester, const ImpactAnalysisView()));
  testWidgets('probe penukaran_view', (tester) async => _pump(tester, const PenukaranView()));
  testWidgets('probe riwayat_view', (tester) async => _pump(tester, const RiwayatSetorView()));
  testWidgets('probe profile_view', (tester) async => _pump(tester, const ProfileView()));
  testWidgets('probe setor_popok_view', (tester) async => _pump(tester, const SetorPopokView()));
  testWidgets('probe tiket_setor_view', (tester) async => _pump(tester, const TiketSetorView(ticketId: '')));
  testWidgets('probe bukti_setor_view', (tester) async => _pump(tester, const BuktiSetorView()));
  testWidgets('probe detail_mitra_view', (tester) async => _pump(tester, const DetailMitraView(mitraId: '')));
  testWidgets('probe mitra_detail_transaksi_view', (tester) async => _pump(tester, const MitraDetailTransaksiView(orderId: '')));
  testWidgets('probe detail_produk_view', (tester) async => _pump(tester, const DetailProdukView(productId: '')));
  testWidgets('probe rincian_pesanan_view', (tester) async => _pump(tester, const RincianPesananView(orderId: '')));
  testWidgets('probe pesanan_saya_view', (tester) async => _pump(tester, const PesananSayaView()));
  testWidgets('probe bayar_tagihan_view', (tester) async => _pump(tester, const BayarTagihanView()));
}
