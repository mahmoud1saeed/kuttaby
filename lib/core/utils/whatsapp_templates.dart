import 'dart:convert';

import 'package:equatable/equatable.dart';

enum WhatsAppTemplateType {
  absenceNotice('إشعار غياب'),
  paymentReminder('تذكير بسداد المتبقي'),
  monthlySummarySingle('ملخص شهري (طالب)'),
  monthlySummaryFamily('ملخص شهري (الإخوات)');

  const WhatsAppTemplateType(this.labelAr);
  final String labelAr;
}

class WhatsAppTemplates extends Equatable {
  const WhatsAppTemplates({
    this.absenceNotice = defaultAbsenceNotice,
    this.paymentReminder = defaultPaymentReminder,
    this.monthlySummarySingle = defaultMonthlySummarySingle,
    this.monthlySummaryFamily = defaultMonthlySummaryFamily,
  });

  static const List<String> placeholders = [
    '{student_name}',
    '{remaining_amount}',
    '{kuttab_name}',
    '{month}',
    '{siblings_summary}',
  ];

  static const String defaultAbsenceNotice =
      'السلام عليكم ورحمة الله وبركاته، نحيطكم علماً بأن الطالب {student_name} '
      'قد تغيب عن حلقة {kuttab_name} اليوم. نرجو الاطمئنان عليه وإبلاغنا في حال '
      'وجود عذر. جزاكم الله خيراً.';

  static const String defaultPaymentReminder =
      'السلام عليكم ورحمة الله وبركاته، تذكير لطيف بسداد المتبقي من اشتراك '
      'شهر {month} للطالب {student_name} في {kuttab_name} وقدره {remaining_amount}. '
      'جزاكم الله خيراً.';

  static const String defaultMonthlySummarySingle =
      'السلام عليكم ورحمة الله وبركاته، ملخص شهر {month} للطالب {student_name} '
      'في {kuttab_name}:\nالمتبقي: {remaining_amount}.\nبارك الله فيكم وفي أبنائكم.';

  static const String defaultMonthlySummaryFamily =
      'السلام عليكم ورحمة الله وبركاته، ملخص اشتراكات شهر {month} في '
      '{kuttab_name}:\n{siblings_summary}\nالإجمالي المتبقي: {remaining_amount}.\n'
      'جزاكم الله خيراً.';

  final String absenceNotice;
  final String paymentReminder;
  final String monthlySummarySingle;
  final String monthlySummaryFamily;

  String byType(WhatsAppTemplateType type) => switch (type) {
    WhatsAppTemplateType.absenceNotice => absenceNotice,
    WhatsAppTemplateType.paymentReminder => paymentReminder,
    WhatsAppTemplateType.monthlySummarySingle => monthlySummarySingle,
    WhatsAppTemplateType.monthlySummaryFamily => monthlySummaryFamily,
  };

  WhatsAppTemplates copyWithType(WhatsAppTemplateType type, String value) {
    return switch (type) {
      WhatsAppTemplateType.absenceNotice => copyWith(absenceNotice: value),
      WhatsAppTemplateType.paymentReminder => copyWith(paymentReminder: value),
      WhatsAppTemplateType.monthlySummarySingle => copyWith(
        monthlySummarySingle: value,
      ),
      WhatsAppTemplateType.monthlySummaryFamily => copyWith(
        monthlySummaryFamily: value,
      ),
    };
  }

  WhatsAppTemplates copyWith({
    String? absenceNotice,
    String? paymentReminder,
    String? monthlySummarySingle,
    String? monthlySummaryFamily,
  }) => WhatsAppTemplates(
    absenceNotice: absenceNotice ?? this.absenceNotice,
    paymentReminder: paymentReminder ?? this.paymentReminder,
    monthlySummarySingle: monthlySummarySingle ?? this.monthlySummarySingle,
    monthlySummaryFamily: monthlySummaryFamily ?? this.monthlySummaryFamily,
  );

  String toJsonString() => jsonEncode({
    'absenceNotice': absenceNotice,
    'paymentReminder': paymentReminder,
    'monthlySummarySingle': monthlySummarySingle,
    'monthlySummaryFamily': monthlySummaryFamily,
  });

  factory WhatsAppTemplates.fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const WhatsAppTemplates();
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return WhatsAppTemplates(
        absenceNotice:
            (map['absenceNotice'] as String?) ?? defaultAbsenceNotice,
        paymentReminder:
            (map['paymentReminder'] as String?) ?? defaultPaymentReminder,
        monthlySummarySingle:
            (map['monthlySummarySingle'] as String?) ??
            defaultMonthlySummarySingle,
        monthlySummaryFamily:
            (map['monthlySummaryFamily'] as String?) ??
            defaultMonthlySummaryFamily,
      );
    } catch (_) {
      return const WhatsAppTemplates();
    }
  }

  @override
  List<Object?> get props => [
    absenceNotice,
    paymentReminder,
    monthlySummarySingle,
    monthlySummaryFamily,
  ];
}
