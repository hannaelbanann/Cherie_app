import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CHÉRIE app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TestWidgetsApp());
    await tester.pump();

    expect(find.text('CHÉRIE'), findsWidgets);
  });
}