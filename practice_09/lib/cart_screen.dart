import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/book.dart';
import 'models/cart.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _showTotal = true;

  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text('This will remove every book from the cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (confirmed == true) context.read<Cart>().clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          TextButton.icon(
            onPressed: _confirmClear,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear cart'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<Cart>(
              builder: (context, cart, _) {
                final items = cart.items;
                if (items.isEmpty) {
                  return const Center(child: Text('Your cart is empty'));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      CartItemRow(book: items[index], cart: cart),
                );
              },
            ),
          ),
          Consumer<Cart>(
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.receipt_long_outlined),
                SizedBox(width: 8),
                Text('Total'),
              ],
            ),
            builder: (context, cart, child) => Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  child!,
                  IconButton(
                    tooltip: _showTotal ? 'Hide total' : 'Show total',
                    onPressed: () => setState(() => _showTotal = !_showTotal),
                    icon: Icon(
                      _showTotal ? Icons.expand_less : Icons.expand_more,
                    ),
                  ),
                  const Spacer(),
                  if (_showTotal)
                    Text(
                      '${cart.total} ₸',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CartItemRow extends StatelessWidget {
  const CartItemRow({super.key, required this.book, required this.cart});

  final Book book;
  final Cart cart;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(book.title),
    subtitle: Text('${book.price} ₸ each'),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('×${cart.qtyOf(book)}'),
        IconButton(
          tooltip: 'Increase quantity of ${book.title}',
          onPressed: () => cart.increment(book),
          icon: const Icon(Icons.add),
        ),
        IconButton(
          tooltip: 'Remove ${book.title}',
          onPressed: () => cart.remove(book),
          icon: const Icon(Icons.close),
        ),
      ],
    ),
  );
}
