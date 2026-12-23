// Widget smoke test: aplikasi boots dengan route /splash.
import 'package:flutter_test/flutter_test.dart';

import 'package:pupop/main.dart';

void main() {
  testWidgets('App boots and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const PupopApp());
    await tester.pumpAndSettle();

    expect(find.text('PuPop'), findsOneWidget);
    expect(find.text('Lanjut ke Onboarding'), findsOneWidget);
  });
}
