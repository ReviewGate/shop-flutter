import 'api_client.dart';
import 'models.dart';

class CatalogRepository {
  const CatalogRepository(this._api);

  final ApiClient _api;

  Future<List<Product>> searchProducts(String query, {String? brand}) async {
    final Map<String, dynamic> json = await _api.getJson(
      '/catalog/products',
      {'q': query.trim(), 'limit': '24', if (brand != null) 'brand': brand},
    );

    return (json['items'] as List<dynamic>)
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<String>> fetchBrands() async {
    final Map<String, dynamic> json = await _api.getJson('/catalog/brands');

    // whereType instead of cast: a non-string element in the answer must not crash the screen.
    return (json['brands'] as List<dynamic>? ?? const <dynamic>[]).whereType<String>().toList();
  }
}
