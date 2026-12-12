import 'catalogue.dart';
import 'data.dart';
import 'models.dart';
import 'shelf_state.dart';

void main() {
  final books = rawBooks.map(Book.fromJson).toList();
  final catalogue = Library();
  catalogue.open();
  books.forEach(catalogue.add);

  print(catalogue.buildReport());

  print('\nBooks:');
  print(books.first);
  print('Long book: ${books.first.isLong}');
  print('Borrow label: ${books.first.borrowLabel()}');
  print('Updated copy: ${books.first.copyWith(pages: 500)}');
  print('Incomplete book: ${books.last}');

  print('\nOther items:');
  final LibraryItem magazine =
      const Magazine(title: 'Science Monthly', year: 2024, issue: 12);
  final LibraryItem ghost = const Ghost(title: 'Unknown Manuscript', year: 1980);
  print(magazine.describe());
  print(ghost.describe());
  print('Ghost is old: ${ghost.isOld}');

  print('\nCountry lookup:');
  print('Design Patterns country: ${catalogue.countryOf('Design Patterns')}');
  print('Clean Code country: ${catalogue.countryOf('Clean Code')}');
  print('Missing title: ${catalogue.findByTitle('Not in catalogue')?.title ?? 'not found'}');
  print('Opened at: ${catalogue.openedAt}');

  print('\nCatalogue stats:');
  print('All titles: ${catalogue.titles}');
  print('Books after 2010: ${catalogue.booksAfter2010.map((book) => book.title).toList()}');
  print('Average pages: ${catalogue.averagePages.toStringAsFixed(1)}');
  print('Books per author: ${catalogue.booksPerAuthor}');
  print('Distinct authors: ${catalogue.authorNames}');
  print('Genres: ${catalogue.genres.map((genre) => genre.label).toSet()}');

  print('\nShelf states:');
  final stats = statsOf(books);
  print('Stats: count=${stats.count}, avgPages=${stats.avgPages.toStringAsFixed(1)}');
  print(describe(const Empty()));
  print(describe(Ready(books)));
  print(describe(const Broken('Shelf information is unavailable.')));
}
