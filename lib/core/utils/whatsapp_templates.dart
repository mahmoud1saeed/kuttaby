import 'dart:convert';

import 'package:equatable/equatable.dart';

enum WhatsAppTemplateType {
  absenceNotice('إشعار غياب'),
  paymentReminder('تذكير بسداد المتبقي'),
  monthlySummarySingle('ملخص شهري (طالب)'),
  monthlySummaryFamily('ملخص شهري (الإخوة)');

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

  static const String studentNamePlaceholder = '{اسم_الطالب}';
  static const String remainingAmountPlaceholder = '{المبلغ_المتبقي}';
  static const String kuttabNamePlaceholder = '{اسم_الكتاب}';
  static const String monthPlaceholder = '{الشهر}';
  static const String siblingsSummaryPlaceholder = '{ملخص_الإخوة}';

  static const List<String> placeholders = [
    studentNamePlaceholder,
    remainingAmountPlaceholder,
    kuttabNamePlaceholder,
    monthPlaceholder,
    siblingsSummaryPlaceholder,
  ];

  static const Map<String, String> placeholderDescriptions = {
    studentNamePlaceholder: 'اسم الطالب',
    remainingAmountPlaceholder: 'المبلغ المتبقي',
    kuttabNamePlaceholder: 'اسم الكُتّاب',
    monthPlaceholder: 'الشهر',
    siblingsSummaryPlaceholder: 'ملخص الإخوة',
  };

  static String placeholderLabel(String placeholder) =>
      placeholderDescriptions[placeholder] ?? placeholder;

  static const String defaultAbsenceNotice =
      'السلام عليكم ورحمة الله وبركاته، نحيطكم علماً بأن الطالب {اسم_الطالب} '
      'قد تغيّب عن حلقة {اسم_الكتاب} اليوم. نرجو الاطمئنان عليه وإبلاغنا في حال '
      'وجود عذر. جزاكم الله خيراً.';

  static const String defaultPaymentReminder =
      'السلام عليكم ورحمة الله وبركاته، تذكير لطيف بسداد المبلغ المتبقي من '
      'اشتراك شهر {الشهر} للطالب {اسم_الطالب} في {اسم_الكتاب}، وقدره '
      '{المبلغ_المتبقي}. جزاكم الله خيراً.';

  static const String defaultMonthlySummarySingle =
      'السلام عليكم ورحمة الله وبركاته، ملخص شهر {الشهر} للطالب {اسم_الطالب} '
      'في {اسم_الكتاب}:\nالمتبقي: {المبلغ_المتبقي}.\nبارك الله فيكم وفي أبنائكم.';

  static const String defaultMonthlySummaryFamily =
      'السلام عليكم ورحمة الله وبركاته، ملخص اشتراكات شهر {الشهر} في '
      '{اسم_الكتاب}:\n{ملخص_الإخوة}\nإجمالي المتبقي: {المبلغ_المتبقي}.\n'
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

  WhatsAppTemplates copyWithType(WhatsAppTemplateType type, String value) =>
      switch (type) {
        WhatsAppTemplateType.absenceNotice => copyWith(absenceNotice: value),
        WhatsAppTemplateType.paymentReminder => copyWith(
          paymentReminder: value,
        ),
        WhatsAppTemplateType.monthlySummarySingle => copyWith(
          monthlySummarySingle: value,
        ),
        WhatsAppTemplateType.monthlySummaryFamily => copyWith(
          monthlySummaryFamily: value,
        ),
      };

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

  static String _pick(Object? raw, String fallback) =>
      raw is String && raw.trim().isNotEmpty ? raw : fallback;

  factory WhatsAppTemplates.fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return const WhatsAppTemplates();
    }
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return WhatsAppTemplates(
        absenceNotice: _pick(m['absenceNotice'], defaultAbsenceNotice),
        paymentReminder: _pick(m['paymentReminder'], defaultPaymentReminder),
        monthlySummarySingle: _pick(
          m['monthlySummarySingle'],
          defaultMonthlySummarySingle,
        ),
        monthlySummaryFamily: _pick(
          m['monthlySummaryFamily'],
          defaultMonthlySummaryFamily,
        ),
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
