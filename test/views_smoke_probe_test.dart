// Smoke probe: render halaman utama (Home, Penukaran, Riwayat, Profile) di
// viewport kecil agar regresi white screen / overflow layout cepat ketahuan.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/home/home_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/penukaran/penukaran_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/profile/profile_view.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/riwayat/riwayat_setor_view.dart';

void main() {
  for (final Widget view in <Widget>[
    const HomeView(),
    const PenukaranView(),
    const RiwayatSetorView(),
    const ProfileView(),
  ]) {
    testWidgets('render ${view.runtimeType}', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      await tester.pumpWidget(ProviderScope(child: MaterialApp(home: view)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    });
  }
}
