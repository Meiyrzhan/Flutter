import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:practice_08/main.dart';

void main() {
  testWidgets('filter and header react to changes', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Reading list (5)'), findsOneWidget);
    expect(find.text('1220'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    expect(find.text('Reading list (4)'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('Reading list (3)'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();
    expect(find.text('Reading list (5)'), findsOneWidget);
  });

  testWidgets('empty form shows exactly the three required errors',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('At least 2 characters'), findsOneWidget);
    expect(find.text('Author is required'), findsOneWidget);
    expect(find.text('A whole number above 0'), findsOneWidget);
    expect(find.textContaining('Enter a year'), findsNothing);
  });
}
