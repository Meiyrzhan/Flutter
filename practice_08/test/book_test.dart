import 'package:flutter_test/flutter_test.dart';
import 'package:practice_08/models/book.dart';

void main() {
  test('the seed has the expected page and unread counts', () {
    expect(totalPages(seed), 1220);
    expect(unread(seed).length, 4);
    expect(authors(seed).length, 5);
  });

  test('fromMap provides defaults and hides a missing year', () {
    final book = Book.fromMap({'title': 'X', 'author': 'Y', 'pages': 10});
    expect(book.read, false);
    expect(book.year, isNull);
    expect(book.toString(), 'X — Y, 10 pp.');
  });

  test('year is shown only when available', () {
    expect(seed[1].toString(),
        'Null Safety for Humans — B. Seitkali, 196 pp. (2022)');
  });

  test('authors keeps the original order without duplicates', () {
    final books = [
      Book(title: 'One', author: 'A', pages: 5),
      Book(title: 'Two', author: 'B', pages: 6),
      Book(title: 'Three', author: 'A', pages: 7),
    ];
    expect(authors(books), ['A', 'B']);
    expect(totalPages(books), 18);
  });
}
