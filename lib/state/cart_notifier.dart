import 'package:flutter/foundation.dart';

import '../data/cart_repository.dart';
import '../data/models.dart';

enum CartStatus { loading, error, ready }

/// The cart state is shared by the header badge and the cart screen.
class CartNotifier extends ChangeNotifier {
  CartNotifier(this._repository) {
    reload();
  }

  final CartRepository _repository;

  CartStatus _status = CartStatus.loading;
  Cart _cart = const Cart(items: []);

  CartStatus get status => _status;
  Cart get cart => _cart;
  int get itemCount => _cart.itemCount;

  Future<void> reload() => _apply(_repository.fetchCart());

  Future<void> addItem(String productId) => _apply(_repository.addItem(productId));

  Future<void> _apply(Future<Cart> load) async {
    try {
      _cart = await load;
      _status = CartStatus.ready;
    } catch (_) {
      _status = CartStatus.error;
    }

    notifyListeners();
  }
}
