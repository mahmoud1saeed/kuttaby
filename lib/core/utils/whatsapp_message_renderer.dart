import 'currency_formatter.dart';
import 'whatsapp_templates.dart';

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
        .replaceAll(WhatsAppTemplates.studentNamePlaceholder, studentName)
        .replaceAll('{student_name}', studentName)
        .replaceAll(WhatsAppTemplates.remainingAmountPlaceholder, amountStr)
        .replaceAll('{remaining_amount}', amountStr)
        .replaceAll(WhatsAppTemplates.kuttabNamePlaceholder, kuttabName)
        .replaceAll('{kuttab_name}', kuttabName)
        .replaceAll(WhatsAppTemplates.monthPlaceholder, month)
        .replaceAll('{month}', month)
        .replaceAll(
          WhatsAppTemplates.siblingsSummaryPlaceholder,
          siblingsSummary,
        )
        .replaceAll('{siblings_summary}', siblingsSummary);
  }

  static String buildSiblingsSummary(
    List<({String name, double remaining})> items,
  ) {
    if (items.isEmpty) {
      return '';
    }
    return items
        .map((e) => '- ${e.name}: ${CurrencyFormatter.format(e.remaining)}')
        .join('\n');
  }
}
