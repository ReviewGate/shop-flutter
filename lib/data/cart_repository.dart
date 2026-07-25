import 'api_client.dart';
import 'models.dart';

class CartRepository {
  const CartRepository(this._api);

  final ApiClient _api;

  Future<Cart> fetchCart() async => Cart.fromJson(await _api.getJson('/cart'));

  Future<Cart> addItem(String productId) async =>
      Cart.fromJson(await _api.postJson('/cart/items', {'product_id': productId, 'quantity': 1}));
}
