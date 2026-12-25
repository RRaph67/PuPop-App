import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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
    final t = find.text('Mitra 1 – Sudimoro');
    final ro = t.evaluate().first.findRenderObject();
    debugPrint('text render=${ro is RenderBox ? ro.size : "n/a"}');
    var node = t.evaluate().first;
    for (int i=0;i<6 && node!=null;i++){
      node = node.findAncestorRenderObject();
      if (node is RenderBox) {
        debugPrint('anc ${i} size=${node.size}');
      }
    }
  });
}
