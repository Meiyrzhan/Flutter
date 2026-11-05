import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_badge.dart';
import 'models/book.dart';
import 'models/cart.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    debugPrint('BooksScreen build');
    final query = _searchText.trim().toLowerCase();
    final matchingBooks = books.where(
      (book) =>
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query),
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Books'),
        actions: const <Widget>[CartBadge()],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              onChanged: (text) => setState(() => _searchText = text),
              decoration: const InputDecoration(
                hintText: 'Search books or authors',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
        ),
      ),
      body: matchingBooks.isEmpty
          ? const Center(child: Text('No books found.'))
          : ListView.builder(
              itemCount: matchingBooks.length,
              itemBuilder: (context, index) =>
                  _BookRow(book: matchingBooks[index]),
            ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    debugPrint('row ${book.title}');
    final isAdded = context.select<Cart, bool>(
      (cart) => cart.qtyOf(book) > 0,
    );

    return ListTile(
      title: Text(book.title),
      subtitle: Text('${book.author} · ${book.price} ₸'),
      trailing: isAdded
          ? const Text('Added')
          : OutlinedButton(
              onPressed: () {
                final ok = context.read<Cart>().add(book);
                if (ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added')),
                  );
                }
              },
              child: const Text('Add'),
            ),
    );
  }
}
