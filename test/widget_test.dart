import 'package:flutter_test/flutter_test.dart';
import 'package:l4/main.dart';

void main() {
  testWidgets('Taxi Fare App shows dropdowns and button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('CHECK FARE'), findsOneWidget);
    expect(find.text('FROM:'), findsOneWidget);
    expect(find.text('TO:'), findsOneWidget);
    expect(find.text('Pretoria Edition - Know Your Fare Before You Go'),
        findsOneWidget);
  });
}