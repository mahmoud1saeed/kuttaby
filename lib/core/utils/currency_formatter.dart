abstract final class CurrencyFormatter {
  static String format(double amount, {bool withUnit = true}) {
    final rounded = (amount * 100).roundToDouble() / 100;
    final isWhole = (rounded - rounded.truncateToDouble()).abs() < 0.001;
    final text = isWhole
        ? rounded.toInt().toString()
        : rounded.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '');
    return withUnit ? '$text ج.م' : text;
  }
}
