import 'package:flutter_test/flutter_test.dart';
import 'package:practice_09/models/book.dart';
import 'package:practice_09/models/cart.dart';

void main() {
  test('add does not allow the same book twice', () {
    final cart = Cart();
    addTearDown(cart.dispose);

    expect(cart.add(books[0]), isTrue);
    expect(cart.add(books[0]), isFalse);
    expect(cart.count, 1);
    expect(cart.total, 4200);
    expect(cart.qtyOf(books[0]), 1);
  });

  test('quantities affect the price, not the distinct book count', () {
    final cart = Cart();
    addTearDown(cart.dispose);

    cart.add(books[0]);
    cart.add(books[1]);
    cart.increment(books[0]);
    expect(cart.count, 2);
    expect(cart.qtyOf(books[0]), 2);
    expect(cart.total, 11500);
  });

  test('items cannot be changed from outside the model', () {
    final cart = Cart();
    addTearDown(cart.dispose);

    cart.add(books[0]);
    expect(() => cart.items.add(books[1]), throwsUnsupportedError);
    expect(cart.count, 1);
  });

  test('only real changes notify listeners', () {
    final cart = Cart();
    addTearDown(cart.dispose);
    var notifications = 0;
    cart.addListener(() => notifications++);

    expect(cart.add(books[0]), isTrue);
    expect(cart.add(books[0]), isFalse);
    cart.increment(books[1]);
    cart.increment(books[0]);
    cart.remove(books[1]);
    cart.remove(books[0]);
    cart.clear();
    expect(notifications, 3);

    cart.add(books[0]);
    cart.clear();
    expect(cart.count, 0);
    expect(cart.total, 0);
    expect(notifications, 5);
  });
}
