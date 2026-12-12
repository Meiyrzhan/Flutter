import 'models.dart';

class Library {
  final List<LibraryItem> items;

  Library() : items = <LibraryItem>[];

  late final DateTime openedAt;
  String? _cachedReport;

  void open() {
    openedAt = DateTime.now();
  }

  void add(LibraryItem item) {
    items.add(item);
    _cachedReport = null;
  }

  Book? findByTitle(String title) {
    final matches = items.whereType<Book>().where((book) => book.title == title);
    return matches.isEmpty ? null : matches.first;
  }

  String countryOf(String title) =>
      findByTitle(title)?.author.country ?? 'unknown';

  String buildReport() => _cachedReport ??= displayLines.join('\n');


  List<String> get titles => items.map((item) => item.title).toList();

  List<Book> get booksAfter2010 => items
      .whereType<Book>()
      .where((book) => book.year > 2010)
      .toList();

  // fold handles an empty list, unlike reduce.
  double get averagePages => items.whereType<Book>().isEmpty
      ? 0.0
      : items.whereType<Book>().fold<int>(
            0,
            (total, book) => total + book.pages,
          ) /
          items.whereType<Book>().length;

  Map<String, int> get booksPerAuthor => {
        for (final author in authorNames)
          author: items
              .whereType<Book>()
              .where((book) => book.author.name == author)
              .length,
      };

  Set<String> get authorNames =>
      items.whereType<Book>().map((book) => book.author.name).toSet();

  Set<Genre> get genres =>
      items.whereType<Book>().map((book) => book.genre).toSet();

  List<String> get displayLines => [
        'CATALOGUE',
        for (final book in items.whereType<Book>())
          '${book.title} (${book.year})',
        ...authorNames,
        if (items.whereType<Book>().any((book) => book.pages == 0))
          '(incomplete data)',
      ];
}
