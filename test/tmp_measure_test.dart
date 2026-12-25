import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/rendering.dart';
// ignore: always_use_package_imports
import 'package:material_ui/material_ui.dart';
// ignore: always_use_package_imports
import 'package:pupop/ui/features/home/home_view.dart';

void main() {
  testWidgets('measure mitra card height', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpWidget(ProviderScope(child: MaterialApp(home: const HomeView())));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final svgs = find.byIcon(Icons.home);
    for (final el in svgs.evaluate()) {
      final ro = el.findRenderObject();
      if (ro is RenderBox) {
        debugPrint('mitra svg render box size=${ro.size}');
      }
    }
  });
}
