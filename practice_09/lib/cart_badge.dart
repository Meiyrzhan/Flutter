import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/cart.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('badge build');
    final count = const bool.fromEnvironment('BADGE_USE_WATCH')
        ? context.watch<Cart>().count
        : context.select<Cart, int>((cart) => cart.count);

    return IconButton(
      tooltip: 'Open cart',
      onPressed: () => Navigator.of(context).pushNamed('/cart'),
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Badge(
            label: Text('$count'),
            child: const Icon(Icons.shopping_cart_outlined, size: 20),
          ),
          const CartPrice(),
        ],
      ),
    );
  }
}

class CartPrice extends StatelessWidget {
  const CartPrice({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.select<Cart, int>((cart) => cart.total);
    return Text('$total ₸', style: const TextStyle(fontSize: 10));
  }
}
