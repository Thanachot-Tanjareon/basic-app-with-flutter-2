import 'package:flutter_test/flutter_test.dart';

import 'package:app3_tit12_06/main.dart';

void main() {
  testWidgets('App renders menu page with calculator options', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify menu title and calculator cards
    expect(find.text('Calculator Menu'), findsOneWidget);
    expect(find.text('BMI Calculation'), findsOneWidget);
    expect(find.text('Kilometer to Miles'), findsOneWidget);

    // Tap on BMI Calculation card
    await tester.tap(find.text('BMI Calculation'));
    await tester.pumpAndSettle();

    // Verify navigation to BMI Calculation page
    expect(find.text('Weight (kg)'), findsOneWidget);
    expect(find.text('Height (meter)'), findsOneWidget);
  });
}
