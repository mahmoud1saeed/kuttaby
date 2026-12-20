import 'package:equatable/equatable.dart';

import '../../../../core/utils/whatsapp_templates.dart';

class AppSettings extends Equatable {
  const AppSettings({
    this.kuttabName = 'كُتّابي',
    this.absenceAlertThreshold = 3,
    this.evaluationLevels = defaultEvaluationLevels,
    this.whatsappTemplates = const WhatsAppTemplates(),
    this.hasPendingBackup = false,
    this.lastBackupAt,
    this.googleAccountEmail,
  });

  static const List<String> defaultEvaluationLevels = [
    'ممتاز',
    'جيد جدًا',
    'جيد',
    'يحتاج تحسين',
  ];

  final String kuttabName;
  final int absenceAlertThreshold;
  final List<String> evaluationLevels;
  final WhatsAppTemplates whatsappTemplates;
  final bool hasPendingBackup;
  final DateTime? lastBackupAt;
  final String? googleAccountEmail;

  AppSettings copyWith({
    String? kuttabName,
    int? absenceAlertThreshold,
    List<String>? evaluationLevels,
    WhatsAppTemplates? whatsappTemplates,
    bool? hasPendingBackup,
    DateTime? lastBackupAt,
    String? googleAccountEmail,
  }) {
    return AppSettings(
      kuttabName: kuttabName ?? this.kuttabName,
      absenceAlertThreshold:
          absenceAlertThreshold ?? this.absenceAlertThreshold,
      evaluationLevels: evaluationLevels ?? this.evaluationLevels,
      whatsappTemplates: whatsappTemplates ?? this.whatsappTemplates,
      hasPendingBackup: hasPendingBackup ?? this.hasPendingBackup,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      googleAccountEmail: googleAccountEmail ?? this.googleAccountEmail,
    );
  }

  @override
  List<Object?> get props => [
    kuttabName,
    absenceAlertThreshold,
    evaluationLevels,
    whatsappTemplates,
    hasPendingBackup,
    lastBackupAt,
    googleAccountEmail,
  ];
}
