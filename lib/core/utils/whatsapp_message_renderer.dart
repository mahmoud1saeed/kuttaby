import 'currency_formatter.dart';

abstract final class WhatsAppMessageRenderer {
  static String render({
    required String template,
    String studentName = '',
    double? remainingAmount,
    String? remainingAmountText,
    String kuttabName = '',
    String month = '',
    String siblingsSummary = '',
  }) {
    final amountStr =
        remainingAmountText ??
        (remainingAmount == null
            ? CurrencyFormatter.format(0)
            : CurrencyFormatter.format(remainingAmount));
    return template
        .replaceAll('{student_name}', studentName)
        .replaceAll('{remaining_amount}', amountStr)
        .replaceAll('{kuttab_name}', kuttabName)
        .replaceAll('{month}', month)
        .replaceAll('{siblings_summary}', siblingsSummary);
  }

  static String buildSiblingsSummary(
    List<({String name, double remaining})> items,
  ) {
    if (items.isEmpty) return '';
    return items
        .map((e) => '- ${e.name}: ${CurrencyFormatter.format(e.remaining)}')
        .join('\n');
  }
}
