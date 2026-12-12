import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:practice_09/main.dart';
import 'package:practice_09/models/book.dart';
import 'package:practice_09/models/cart.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('two books are added and quantity changes only total', (
    tester,
  ) async {
    final cart = Cart();
    addTearDown(cart.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: cart, child: const Shell()),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Add').first);
    await tester.pump();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Add').first);
    await tester.pump();

    expect(cart.count, 2);
    expect(cart.total, 7300);
    await tester.tap(find.byTooltip('Open cart'));
    await tester.pumpAndSettle();

    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('7300 ₸'), findsOneWidget);
    await tester.tap(find.byTooltip('Increase quantity of ${books[0].title}'));
    await tester.pump();
    expect(find.text('×2'), findsOneWidget);
    expect(cart.count, 2);
    expect(find.text('11500 ₸'), findsOneWidget);
  });

  testWidgets('clear cart requires confirmation', (tester) async {
    final cart = Cart();
    addTearDown(cart.dispose);
    cart.add(books[0]);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: cart, child: const Shell()),
    );

    await tester.tap(find.byTooltip('Open cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Clear cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(cart.count, 1);

    await tester.tap(find.widgetWithText(TextButton, 'Clear cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(cart.count, 0);
    expect(find.text('Your cart is empty'), findsOneWidget);
  });
}
