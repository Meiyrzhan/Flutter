import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_04/stopwatch_card.dart';
import 'package:practice_04/tap_card.dart';
import 'package:practice_04/two_way_counter.dart';

void main() {
  testWidgets('tap card can count and confirm reset', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: TapCard())),
    );

    await tester.tap(find.text('Tap this card'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.longPress(find.text('Tap this card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    await tester.longPress(find.text('Tap this card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('counter cannot decrease below zero', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: TwoWayCounter())),
    );

    final minus = find.widgetWithText(OutlinedButton, '−');
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNull);

    await tester.tap(find.text('+'));
    await tester.pump();
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNotNull);

    await tester.tap(find.text('−'));
    await tester.pump();
    expect(tester.widget<OutlinedButton>(minus).onPressed, isNull);
  });

  testWidgets('save is disabled while running', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: TwoWayCounter())),
    );

    await tester.tap(find.text('Save'));
    await tester.pump();
    final save = find.byType(FilledButton).last;
    expect(tester.widget<FilledButton>(save).onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('stopwatch cancels its timer when removed', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StopwatchCard())),
    );

    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('00:01'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SizedBox())),
    );
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });
}
