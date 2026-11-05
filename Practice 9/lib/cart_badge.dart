import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/cart.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('badge build');
    final count = context.select<Cart, int>((cart) => cart.count);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Badge(
          label: Text('$count'),
          child: IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Open cart',
            onPressed: () => Navigator.of(context).pushNamed('/cart'),
          ),
        ),
        const _CartTotalText(),
      ],
    );
  }
}

class _CartTotalText extends StatelessWidget {
  const _CartTotalText();

  @override
  Widget build(BuildContext context) {
    final total = context.select<Cart, int>((cart) => cart.total);
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Text('$total ₸'),
    );
  }
}
