// Probe: render dasar & navigasi komponen inti (capture regresi white screen
// dan overflow layout di PupopHeroHeader / PupopBottomNav / tombol pill).
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/core/widgets/pupop_bottom_nav.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/core/widgets/pupop_callout.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/core/widgets/pupop_hero_header.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/core/widgets/pupop_pill_button.dart';

void main() {
  testWidgets('PupopHeroHeader render tanpa overflow (trailing action)', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Material(
          child: SafeArea(
            child: PupopHeroHeader(
              trailingAction: InkWell(child: Icon(Icons.notifications_none)),
              child: Text('Hallo, Vicent'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('Hallo, Vicent'), findsOneWidget);
  });

  testWidgets('PupopHeroHeader compact render tanpa overflow', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Material(
          child: SafeArea(
            child: PupopHeroHeader(
              compact: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text('Riwayat Setor')],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('Riwayat Setor'), findsOneWidget);
  });

  testWidgets('PupopBottomNav tinggi presisi 68 dan label navigasi', (
    tester,
  ) async {
    int tappedIndex = -1;
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: Column(
            children: [
              const Expanded(child: SizedBox()),
              PupopBottomNav(
                currentIndex: 0,
                onTap: (int index) => tappedIndex = index,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    // Tinggi nav presisi 68.0 (AppConstants.bottomNavHeight).
    final Finder nav = find.byType(PupopBottomNav);
    expect(nav, findsOneWidget);
    expect(tester.getSize(nav.first).height, 68.0);

    // Label tab terdeteksi.
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Tukar'), findsOneWidget);
    expect(find.text('Riwayat'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);

    // Navigasi pada tab ke-2.
    await tester.tap(find.text('Riwayat').last);
    await tester.pumpAndSettle();
    expect(tappedIndex, 2);
  });

  testWidgets('PupopPillButton render dengan label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Material(
          child: SafeArea(child: PupopPillButton(label: 'Tukar')),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('Tukar'), findsOneWidget);
  });

  testWidgets('PupopCallout render dengan pesan', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Material(
          child: SafeArea(
            child: PupopCallout(message: 'Pesan panggilan pabrik'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('Pesan panggilan pabrik'), findsOneWidget);
  });
}
