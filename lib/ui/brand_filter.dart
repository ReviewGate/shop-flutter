import 'package:flutter/material.dart';

import '../data/api_client.dart';
import '../data/catalog_repository.dart';

/// The brand filter chips. The brand list is static, so we take it straight from the repository —
/// adding a method on CatalogNotifier for it felt like too much.
class BrandFilter extends StatefulWidget {
  const BrandFilter({super.key, required this.onBrandSelected});

  final ValueChanged<String?> onBrandSelected;

  @override
  State<BrandFilter> createState() => _BrandFilterState();
}

class _BrandFilterState extends State<BrandFilter> {
  final CatalogRepository _repository = CatalogRepository(ApiClient());
  final ScrollController _scrollController = ScrollController();

  List<String> _brands = const [];
  String? _active;

  @override
  void initState() {
    super.initState();
    _loadBrands();
  }

  Future<void> _loadBrands() async {
    final List<String> brands = await _repository.fetchBrands();

    setState(() {
      _brands = brands;
    });
  }

  void _select(String? brand) {
    final String? next = _active == brand ? null : brand;

    setState(() {
      _active = next;
    });

    widget.onBrandSelected(next);
  }

  @override
  Widget build(BuildContext context) {
    if (_brands.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 48,
      child: ListView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        children: [
          FilterChip(
            label: const Text('All'),
            selected: _active == null,
            onSelected: (_) => _select(null),
          ),
          ..._brands.map(
            (brand) => Padding(
              padding: const EdgeInsets.only(left: 4),
              child: FilterChip(
                label: Text(brand),
                selected: _active == brand,
                onSelected: (_) => _select(brand),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
