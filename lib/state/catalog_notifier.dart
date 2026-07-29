import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/catalog_repository.dart';
import '../data/models.dart';

/// The catalogue screen state: three branches — loading, error, ready (ADR-003).
enum CatalogStatus { loading, error, ready }

/// The single source of catalogue state: widgets take their data and actions from here
/// rather than calling the repository themselves (ADR-001).
class CatalogNotifier extends ChangeNotifier {
  CatalogNotifier(this._repository) {
    search('');
    _loadBrands();
  }

  /// At 200 ms extra requests were going out; at 500 ms the delay was already noticeable.
  static const Duration searchDebounce = Duration(milliseconds: 300);

  final CatalogRepository _repository;

  CatalogStatus _status = CatalogStatus.loading;
  CatalogStatus _brandsStatus = CatalogStatus.loading;
  List<String> _brands = const [];
  List<Product> _products = const [];
  Timer? _debounceTimer;
  int _requestId = 0;
  String _query = '';
  String? _brand;

  CatalogStatus get status => _status;
  List<Product> get products => _products;
  String? get brand => _brand;
  CatalogStatus get brandsStatus => _brandsStatus;
  List<String> get brands => _brands;

  void search(String query) {
    _query = query;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(searchDebounce, _load);
  }

  /// The brand list belongs to the state, not to the widget: the filter no longer
  /// creates a repository of its own and no longer swallows a failed request.
  Future<void> _loadBrands() async {
    try {
      _brands = await _repository.fetchBrands();
      _brandsStatus = CatalogStatus.ready;
    } catch (_) {
      _brandsStatus = CatalogStatus.error;
    }

    notifyListeners();
  }

  void filterByBrand(String? brand) {
    _brand = _brand == brand ? null : brand;
    _debounceTimer?.cancel();
    _load();
  }

  Future<void> _load() async {
    _status = CatalogStatus.loading;
    notifyListeners();

    // The response race is settled with a counter: only the result of the latest request is applied.
    final int requestId = ++_requestId;

    try {
      final List<Product> products =
          await _repository.searchProducts(_query, brand: _brand);
      if (requestId != _requestId) return;

      _products = products;
      _status = CatalogStatus.ready;
    } catch (_) {
      if (requestId != _requestId) return;

      _status = CatalogStatus.error;
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
