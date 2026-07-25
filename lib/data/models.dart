/// The storefront's domain models. Amounts are whole cents (see common/money.dart).
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.priceMinor,
    required this.oldPriceMinor,
    required this.imageUrl,
    required this.isAvailable,
  });

  final String id;
  final String title;
  final String brand;
  final int priceMinor;

  /// The old price for a strike-through; null means there is no discount.
  final int? oldPriceMinor;
  final String imageUrl;
  final bool isAvailable;

  factory Product.fromJson(Map<String, dynamic> json) {
    final int price = json['price_minor'] as int;
    final int? oldPrice = json['old_price_minor'] as int?;

    return Product(
      id: json['id'] as String,
      title: json['title'] as String,
      brand: json['brand'] as String,
      priceMinor: price,
      // After a promotion recalculation the backend sends an old price equal to or below the current one — we do not show it.
      oldPriceMinor: (oldPrice == null || oldPrice <= price) ? null : oldPrice,
      imageUrl: json['image_url'] as String,
      isAvailable: json['is_available'] as bool,
    );
  }
}

class CartItem {
  const CartItem({
    required this.productId,
    required this.title,
    required this.priceMinor,
    required this.quantity,
  });

  final String productId;
  final String title;
  final int priceMinor;
  final int quantity;

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        productId: json['product_id'] as String,
        title: json['title'] as String,
        priceMinor: json['price_minor'] as int,
        quantity: json['quantity'] as int,
      );
}

class Cart {
  const Cart({required this.items});

  final List<CartItem> items;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  int get totalMinor => items.fold(0, (sum, item) => sum + item.priceMinor * item.quantity);

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        items: (json['items'] as List<dynamic>)
            .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
}
