import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static String format(double amount, {bool hideBalance = false, bool showSign = false}) {
    if (hideBalance) return '₹•••••';
    final formatted = _inrFormat.format(amount.abs());
    if (!showSign) return formatted;
    return amount >= 0 ? '+$formatted' : '-$formatted';
  }
}
