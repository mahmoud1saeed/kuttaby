import 'package:equatable/equatable.dart';

import '../../../../core/utils/whatsapp_templates.dart';

enum AppThemeMode {
  system('system', 'تلقائي'),
  light('light', 'فاتح'),
  dark('dark', 'داكن');

  const AppThemeMode(this.storageValue, this.labelAr);

  final String storageValue;
  final String labelAr;

  static AppThemeMode fromStorage(String? value) {
    return AppThemeMode.values.firstWhere(
      (mode) => mode.storageValue == value,
      orElse: () => AppThemeMode.system,
    );
  }
}

class AppSettings extends Equatable {
  const AppSettings({
    this.kuttabName = 'دار الفاروق',
    this.absenceAlertThreshold = 3,
    this.evaluationLevels = defaultEvaluationLevels,
    this.whatsappTemplates = const WhatsAppTemplates(),
    this.hasPendingBackup = false,
    this.lastBackupAt,
    this.googleAccountEmail,
    this.themeMode = AppThemeMode.system,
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
  final AppThemeMode themeMode;

  AppSettings copyWith({
    String? kuttabName,
    int? absenceAlertThreshold,
    List<String>? evaluationLevels,
    WhatsAppTemplates? whatsappTemplates,
    bool? hasPendingBackup,
    DateTime? lastBackupAt,
    String? googleAccountEmail,
    AppThemeMode? themeMode,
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
      themeMode: themeMode ?? this.themeMode,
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
    themeMode,
  ];
}
