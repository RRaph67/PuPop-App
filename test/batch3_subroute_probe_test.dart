// Batch 3 smoke probe: render rute sub-halaman setor popok & sub-views penukaran.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/setor_popok/setor_popok_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/setor_popok/pilih_mitra_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/setor_popok/detail_mitra_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/setor_popok/tiket_setor_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/setor_popok/bukti_setor_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/detail_produk_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/keranjang_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/bayar_tagihan_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/sukses_toko_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/sukses_pembayaran_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/pesanan_saya_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/rincian_pesanan_view.dart';

void main() {
  final List<Widget Function()> views = <Widget Function()>[
    () => const SetorPopokView(),
    () => const PilihMitraView(),
    () => DetailMitraView(mitraId: 'mitra-1'),
    () => TiketSetorView(ticketId: 'ticket-1'),
    () => const BuktiSetorView(),
    () => DetailProdukView(productId: 'prod-1'),
    () => const KeranjangView(),
    () => const BayarTagihanView(),
    () => const SuksesTokoView(),
    () => const SuksesPembayaranView(),
    () => const PesananSayaView(),
    () => RincianPesananView(orderId: 'order-1'),
  ];

  for (final Widget Function() view in views) {
    testWidgets('render ${view().runtimeType}', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      await tester.pumpWidget(ProviderScope(child: MaterialApp(home: view())));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    });
  }
}
