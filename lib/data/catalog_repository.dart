import 'api_client.dart';
import 'models.dart';

class CatalogRepository {
  const CatalogRepository(this._api);

  final ApiClient _api;

  Future<List<Product>> searchProducts(String query) async {
    final Map<String, dynamic> json = await _api.getJson(
      '/catalog/products',
      {'q': query.trim(), 'limit': '24'},
    );

    return (json['items'] as List<dynamic>)
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
