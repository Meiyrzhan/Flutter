import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:screens_lead/main.dart';

void main() {
  testWidgets('Student list opens the detail screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ListTile), findsNWidgets(8));
    expect(find.text('Aida Akhmetova'), findsOneWidget);

    await tester.tap(find.text('Aida Akhmetova'));
    await tester.pumpAndSettle();

    expect(find.text('IT-2302'), findsOneWidget);
    expect(find.text('aida@kbtu.kz'), findsOneWidget);
  });

  testWidgets('Save sends the edited name to details', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Aida Akhmetova'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Aida New Name');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Aida New Name'), findsOneWidget);
    expect(find.text('aida@kbtu.kz'), findsOneWidget);
  });

  testWidgets('Dirty edits ask before discarding', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Aida Akhmetova'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Unsaved');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);

    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Unsaved'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();

    expect(find.text('Aida Akhmetova'), findsOneWidget);
    expect(find.text('Unsaved'), findsNothing);
  });
}
