import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: always_use_package_imports
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/home/home_view.dart';

void main() {
  testWidgets('pageview carousel snap', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpWidget(ProviderScope(child: MaterialApp(home: const HomeView())));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final pv = find.byType(PageView);
    expect(pv, findsOneWidget);
    final rect = tester.getRect(pv.first);
    // drag far enough to advance one page
    await tester.dragFrom(rect.center, const Offset(-250, 0));
    await tester.pumpAndSettle(const Duration(milliseconds: 300));
    // Mitra 2 should now be visible
    expect(find.text('Mitra 2 – Blimbing'), findsOneWidget);
    expect(find.text('Mitra 1 – Sudimoro'), findsNothing);
  });
}
