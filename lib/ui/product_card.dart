import 'package:flutter/material.dart';

import '../common/money.dart';
import '../common/strings.dart';
import '../data/models.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onAddToCart});

  final Product product;
  final ValueChanged<String> onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.imageUrl, height: 160, fit: BoxFit.cover),
            Text(product.brand),
            Text(product.title),
            Text(Money.formatCents(product.priceMinor)),
            if (product.oldPriceMinor != null)
              Semantics(
                label: AppStrings.cardOldPrice,
                child: Text(
                  Money.formatCents(product.oldPriceMinor!),
                  style: const TextStyle(decoration: TextDecoration.lineThrough),
                ),
              ),
            if (product.isAvailable)
              ElevatedButton(
                onPressed: () => onAddToCart(product.id),
                child: const Text(AppStrings.cardAdd),
              )
            else
              const Text(AppStrings.cardUnavailable),
          ],
        ),
      ),
    );
  }
}
