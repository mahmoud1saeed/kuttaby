import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/utils/phone_normalizer.dart';
import 'package:kuttaby/core/utils/whatsapp_launcher.dart';
import 'package:kuttaby/core/utils/whatsapp_message_renderer.dart';
import 'package:kuttaby/core/utils/whatsapp_templates.dart';

void main() {
  test('renders all WhatsApp placeholders accurately', () {
    const template =
        '{kuttab_name}|{student_name}|{month}|{remaining_amount}|{siblings_summary}';
    final summary = WhatsAppMessageRenderer.buildSiblingsSummary([
      (name: 'أحمد', remaining: 100),
      (name: 'عمر', remaining: 50.5),
    ]);

    final rendered = WhatsAppMessageRenderer.render(
      template: template,
      kuttabName: 'دار الفرقان',
      studentName: 'أحمد محمد',
      month: 'ديسمبر 2026',
      remainingAmount: 150.5,
      siblingsSummary: summary,
    );

    expect(rendered, contains('دار الفرقان'));
    expect(rendered, contains('أحمد محمد'));
    expect(rendered, contains('ديسمبر 2026'));
    expect(rendered, contains('150.5 ج.م'));
    expect(rendered, contains('- أحمد: 100 ج.م'));
    expect(rendered, contains('- عمر: 50.5 ج.م'));
  });

  test('templates JSON round-trip preserves customized text', () {
    const original = WhatsAppTemplates(
      absenceNotice: 'غياب {student_name}',
      paymentReminder: 'تذكير {remaining_amount}',
      monthlySummarySingle: 'ملخص {student_name} - {month}',
      monthlySummaryFamily: 'إخوات:\n{siblings_summary}',
    );
    final restored = WhatsAppTemplates.fromJsonString(original.toJsonString());
    expect(restored, equals(original));
  });

  test('normalizes local Egyptian and international phone numbers', () {
    expect(PhoneNormalizer.normalizeForWhatsApp('01012345678'), '201012345678');
    expect(
      PhoneNormalizer.normalizeForWhatsApp('+20 10-1234-5678'),
      '201012345678',
    );
    expect(
      PhoneNormalizer.normalizeForWhatsApp('00201012345678'),
      '201012345678',
    );
    expect(PhoneNormalizer.normalizeForWhatsApp('123'), isNull);
    expect(PhoneNormalizer.normalizeForWhatsApp(''), isNull);
  });

  test('builds valid wa.me URI with encoded message', () {
    final uri = WhatsAppLauncher.buildUri(
      phone: '01012345678',
      message: 'السلام عليكم',
    );
    expect(uri, isNotNull);
    expect(uri!.scheme, equals('https'));
    expect(uri.host, equals('wa.me'));
    expect(uri.path, equals('/201012345678'));
    expect(uri.queryParameters['text'], equals('السلام عليكم'));
  });
}
