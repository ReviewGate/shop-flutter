import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/strings.dart';
import '../state/cart_notifier.dart';
import '../state/catalog_notifier.dart';
import 'brand_filter.dart';
import 'product_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    // The controller is released: otherwise it outlives the screen and leaks (ADR-002).
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CatalogNotifier catalog = context.watch<CatalogNotifier>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(AppStrings.catalogTitle),
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(hintText: AppStrings.catalogSearchHint),
            onChanged: catalog.search,
          ),
          BrandFilter(
            status: catalog.brandsStatus,
            brands: catalog.brands,
            active: catalog.brand,
            onBrandSelected: catalog.filterByBrand,
          ),
          Expanded(child: _buildBody(context, catalog)),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, CatalogNotifier catalog) {
    switch (catalog.status) {
      case CatalogStatus.loading:
        return const Center(child: Text(AppStrings.catalogLoading));

      case CatalogStatus.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(AppStrings.catalogErrorTitle),
              ElevatedButton(
                onPressed: () => catalog.search(_searchController.text),
                child: const Text(AppStrings.catalogRetry),
              ),
            ],
          ),
        );

      case CatalogStatus.ready:
        if (catalog.products.isEmpty) {
          return const Center(child: Text(AppStrings.catalogEmpty));
        }

        // ListView.builder for long lists: the items are created lazily (ADR-005).
        return ListView.builder(
          itemCount: catalog.products.length,
          itemBuilder: (context, index) {
            final product = catalog.products[index];

            return ProductCard(
              key: ValueKey(product.id),
              product: product,
              onAddToCart: context.read<CartNotifier>().addItem,
            );
          },
        );
    }
  }
}
