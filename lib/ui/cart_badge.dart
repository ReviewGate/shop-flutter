import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/strings.dart';
import '../state/cart_notifier.dart';

/// The cart badge in the header: the count comes from the provider, which also follows the changes.
class CartBadge extends StatelessWidget {
  const CartBadge({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final int count = context.watch<CartNotifier>().itemCount;

    return Semantics(
      label: AppStrings.cartBadgeLabel(count),
      child: TextButton(onPressed: onTap, child: Text('🛒 $count')),
    );
  }
}
