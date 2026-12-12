import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/cart.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _totalExpanded = true;

  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text('Remove all books from your cart?'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );

    if (!context.mounted) return;
    if (confirmed == true) context.read<Cart>().clear();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Cart'),
      actions: <Widget>[
        IconButton(
          tooltip: 'Clear cart',
          icon: const Icon(Icons.delete_sweep),
          onPressed: _confirmClear,
        ),
      ],
    ),
    body: Column(
      children: <Widget>[
        Expanded(
          child: Consumer<Cart>(
            builder: (context, cart, _) {
              final items = cart.items;
              if (items.isEmpty) {
                return const Center(child: Text('Your cart is empty.'));
              }
              return ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final book = items[index];
                  return ListTile(
                    title: Text(book.title),
                    subtitle: Text('${book.price} ₸ each'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text('×${cart.qtyOf(book)}'),
                        IconButton(
                          icon: const Icon(Icons.add),
                          tooltip: 'Increase ${book.title}',
                          onPressed: () => cart.increment(book),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          tooltip: 'Remove ${book.title}',
                          onPressed: () => cart.remove(book),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
        Row(
          children: <Widget>[
            IconButton(
              tooltip: _totalExpanded ? 'Collapse total' : 'Expand total',
              icon: Icon(
                _totalExpanded ? Icons.expand_less : Icons.expand_more,
              ),
              onPressed: () =>
                  setState(() => _totalExpanded = !_totalExpanded),
            ),
            Expanded(
              child: Consumer<Cart>(
                child: const _TotalCaption(),
                builder: (context, cart, child) => Padding(
                  padding: const EdgeInsets.fromLTRB(4, 12, 20, 20),
                  child: Row(
                    children: <Widget>[
                      child!,
                      const Spacer(),
                      if (_totalExpanded)
                        Text(
                          '${cart.total} ₸',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _TotalCaption extends StatelessWidget {
  const _TotalCaption();

  @override
  Widget build(BuildContext context) => const Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Icon(Icons.receipt_long),
      SizedBox(width: 8),
      Text('Total'),
    ],
  );
}
