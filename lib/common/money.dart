import 'package:intl/intl.dart';

/// Money is whole cents (int) at every level (DTO, model, screen state).
/// double is banned for money: 0.1 + 0.2 != 0.3, and on cart totals that diverges from the receipt.
class Money {
  const Money._();

  static const int centsInDollar = 100;

  static final NumberFormat _format = NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 2,
  );

  /// Cents → "$1,234.56". The single place where money is formatted for the UI.
  static String formatCents(int cents) => _format.format(cents / centsInDollar);
}
