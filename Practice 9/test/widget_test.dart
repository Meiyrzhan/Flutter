import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shop/main.dart';
import 'package:shop/models/cart.dart';

void main() {
  testWidgets('add, badge, increment, remove, confirm clear', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<Cart>(
        create: (_) => Cart(),
        child: const Shell(),
      ),
    );

    expect(find.text('Books'), findsOneWidget);
    expect(find.byType(OutlinedButton), findsNWidgets(6));

    await tester.tap(find.widgetWithText(OutlinedButton, 'Add').first);
    await tester.pumpAndSettle();
    expect(find.byType(OutlinedButton), findsNWidgets(5));
    expect(find.text('1'), findsOneWidget); // Badge count.

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();
    expect(find.text('×1'), findsOneWidget);
    expect(find.text('4200 ₸'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    expect(find.text('×2'), findsOneWidget);
    expect(find.text('8400 ₸'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear cart'));
    await tester.pumpAndSettle();
    expect(find.text('Clear cart?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('×2'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear').last);
    await tester.pumpAndSettle();
    expect(find.text('Your cart is empty.'), findsOneWidget);
  });

  testWidgets('search filters book titles, then restores catalog', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<Cart>(
        create: (_) => Cart(),
        child: const Shell(),
      ),
    );

    await tester.enterText(find.byType(TextField), 'null safety');
    await tester.pumpAndSettle();
    expect(find.text('Null Safety for Humans'), findsOneWidget);
    expect(find.text('Widgets All the Way Down'), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    expect(find.byType(OutlinedButton), findsNWidgets(6));
  });
}
