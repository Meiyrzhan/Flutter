import 'package:flutter_test/flutter_test.dart';
import 'package:shop/models/book.dart';
import 'package:shop/models/cart.dart';

void main() {
  test('duplicate add rejected, quantities and totals are correct', () {
    final cart = Cart();
    addTearDown(cart.dispose);

    expect(cart.add(books[0]), isTrue);
    expect(cart.add(books[1]), isTrue);
    expect(cart.add(books[0]), isFalse);
    expect(cart.count, 2);
    expect(cart.qtyOf(books[0]), 1);
    expect(cart.total, 7300);
    expect(() => cart.items.add(books[2]), throwsUnsupportedError);

    cart.increment(books[1]);
    expect(cart.count, 2); // Distinct books don't change on '+'.
    expect(cart.qtyOf(books[1]), 2);
    expect(cart.total, 10400);

    cart.remove(books[0]);
    expect(cart.count, 1);
    expect(cart.total, 6200);

    cart.clear();
    expect(cart.items, isEmpty);
    expect(cart.total, 0);
  });

  test('notifies only when something actually changes', () {
    final cart = Cart();
    addTearDown(cart.dispose);
    var notifications = 0;
    cart.addListener(() => notifications++);

    cart.increment(books[0]); // absent: no mutation
    cart.remove(books[0]); // absent: no mutation
    cart.clear(); // already empty: no mutation
    expect(notifications, 0);

    cart.add(books[0]);
    cart.add(books[0]); // rejected duplicate: no mutation
    cart.increment(books[0]);
    cart.remove(books[0]);
    expect(notifications, 3);
  });
}
