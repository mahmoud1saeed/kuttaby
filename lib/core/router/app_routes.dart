abstract final class AppRoutes {
  static const String splashName = 'splash';
  static const String splashPath = '/splash';

  static const String dashboardName = 'dashboard';
  static const String dashboardPath = '/dashboard';

  static const String attendanceName = 'attendance';
  static const String attendancePath = 'attendance/:scheduleId';

  static const String pastSessionsName = 'pastSessions';
  static const String pastSessionsPath = 'sessions';

  static const String studentsName = 'students';
  static const String studentsPath = '/students';

  static const String studentProfileName = 'studentProfile';
  static const String studentProfilePath = 'profile/:studentId';

  static const String familyDetailName = 'familyDetail';
  static const String familyDetailPath = 'family/:familyId';

  static const String financeName = 'finance';
  static const String financePath = '/finance';

  static const String settingsName = 'settings';
  static const String settingsPath = '/settings';

  static const String schedulesName = 'schedules';
  static const String schedulesPath = 'schedules';

  static const String paymentPlansName = 'paymentPlans';
  static const String paymentPlansPath = 'payment-plans';

  static const String whatsappTemplatesName = 'whatsappTemplates';
  static const String whatsappTemplatesPath = 'whatsapp-templates';

  static const String backupSettingsName = 'backupSettings';
  static const String backupSettingsPath = 'backup-settings';

  static const String distinguishedStudentsName = 'distinguishedStudents';
  static const String distinguishedStudentsPath = '/distinguished-students';
}
