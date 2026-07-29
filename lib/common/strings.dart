/// User-facing text lives here: a string literal in a widget is banned
/// (ADR-006). We are getting ready to move to arb localisation — the keys are already extracted.
class AppStrings {
  const AppStrings._();

  static const String appTitle = 'Shelf';
  static const String catalogTitle = 'Catalogue';
  static const String catalogBrandFilterAll = 'All';
  static const String catalogBrandFilterError = 'Could not load the brand list';
  static const String catalogSearchHint = 'Name or brand';
  static const String catalogLoading = 'Loading products';
  static const String catalogErrorTitle = 'Could not load the catalogue';
  static const String catalogRetry = 'Retry';
  static const String catalogEmpty = 'Nothing found';
  static const String cardOldPrice = 'Price without the discount';
  static const String cardUnavailable = 'Out of stock';
  static const String cardAdd = 'Add to cart';
  static const String cartTitle = 'Cart';
  static const String cartEmpty = 'Your cart is empty';
  static const String cartTotal = 'Total';

  static String cartBadgeLabel(int count) => 'Cart, items: $count';
  static String catalogResultsCount(int count) => 'Products found: $count';
}
