import 'package:flutter/material.dart';

import '../common/strings.dart';
import '../state/catalog_notifier.dart';

/// The brand filter chips. A presentational widget: the list, the current choice and the
/// loading state all come from CatalogNotifier, so nothing here touches the data layer.
class BrandFilter extends StatelessWidget {
  const BrandFilter({
    super.key,
    required this.status,
    required this.brands,
    required this.active,
    required this.onBrandSelected,
  });

  final CatalogStatus status;
  final List<String> brands;
  final String? active;
  final ValueChanged<String?> onBrandSelected;

  @override
  Widget build(BuildContext context) {
    if (status == CatalogStatus.loading) {
      return const SizedBox.shrink();
    }

    if (status == CatalogStatus.error) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(AppStrings.catalogBrandFilterError),
      );
    }

    if (brands.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 48,
      // ListView.builder: the brand list comes from the API and has no fixed size (ADR-005).
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: brands.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return FilterChip(
              label: Text(AppStrings.catalogBrandFilterAll),
              selected: active == null,
              onSelected: (_) => onBrandSelected(null),
            );
          }

          final String brand = brands[index - 1];

          return Padding(
            padding: const EdgeInsets.only(left: 4),
            child: FilterChip(
              key: ValueKey<String>(brand),
              label: Text(brand),
              selected: active == brand,
              onSelected: (_) => onBrandSelected(brand),
            ),
          );
        },
      ),
    );
  }
}
