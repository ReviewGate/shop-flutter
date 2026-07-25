import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/money.dart';
import '../common/strings.dart';
import '../state/cart_notifier.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartNotifier cart = context.watch<CartNotifier>();

    if (cart.status == CartStatus.loading) {
      return const Center(child: Text(AppStrings.catalogLoading));
    }

    if (cart.status == CartStatus.error) {
      return const Center(child: Text(AppStrings.catalogErrorTitle));
    }

    if (cart.cart.items.isEmpty) {
      return const Center(child: Text(AppStrings.cartEmpty));
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cart.cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.cart.items[index];

              return ListTile(
                key: ValueKey(item.productId),
                title: Text(item.title),
                subtitle: Text('× ${item.quantity}'),
                trailing: Text(Money.formatCents(item.priceMinor * item.quantity)),
              );
            },
          ),
        ),
        Text('${AppStrings.cartTotal}: ${Money.formatCents(cart.cart.totalMinor)}'),
      ],
    );
  }
}
