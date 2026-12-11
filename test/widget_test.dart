import 'package:flutter_test/flutter_test.dart';
import 'package:fairwise/main.dart';

void main() {
  testWidgets('Fairwise shows dropdowns and button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('CHECK FARE'), findsOneWidget);
    expect(find.text('FROM:'), findsOneWidget);
    expect(find.text('TO:'), findsOneWidget);
    expect(find.text('Pretoria Edition - Know Your Fare Before You Go'),
        findsOneWidget);
  });

  testWidgets('Fairwise CHECK FARE button works',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('CHECK FARE'));
    await tester.pumpAndSettle();

    expect(find.textContaining('TAXI FARE'), findsOneWidget);
    expect(find.textContaining('Fare: R28'), findsOneWidget);
  });
}