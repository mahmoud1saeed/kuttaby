import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/backup/backup_preferences.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../domain/entities/app_settings.dart';

class SettingsLocalDataSource implements BackupPreferences {
  const SettingsLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static const String _kuttabNameKey = 'kuttab_name';
  static const String _absenceThresholdKey = 'absence_alert_threshold';
  static const String _evaluationLevelsKey = 'evaluation_levels';
  static const String _whatsappTemplatesKey = 'whatsapp_templates';
  static const String _hasPendingBackupKey = 'has_pending_backup';
  static const String _lastBackupAtKey = 'last_backup_at';
  static const String _googleEmailKey = 'google_account_email';
  static const String themeModeKey = 'theme_mode';

  String getKuttabName() => _prefs.getString(_kuttabNameKey) ?? 'كُتّابي';

  Future<void> setKuttabName(String name) async {
    await _prefs.setString(_kuttabNameKey, name);
  }

  int getAbsenceAlertThreshold() => _prefs.getInt(_absenceThresholdKey) ?? 3;

  Future<void> setAbsenceAlertThreshold(int threshold) async {
    await _prefs.setInt(_absenceThresholdKey, threshold);
  }

  List<String> getEvaluationLevels() {
    final stored = _prefs.getStringList(_evaluationLevelsKey);
    if (stored == null || stored.isEmpty) {
      return AppSettings.defaultEvaluationLevels;
    }
    return stored;
  }

  Future<void> setEvaluationLevels(List<String> levels) async {
    await _prefs.setStringList(_evaluationLevelsKey, levels);
  }

  WhatsAppTemplates getWhatsappTemplates() {
    return WhatsAppTemplates.fromJsonString(
      _prefs.getString(_whatsappTemplatesKey),
    );
  }

  Future<void> setWhatsappTemplates(WhatsAppTemplates templates) async {
    await _prefs.setString(_whatsappTemplatesKey, templates.toJsonString());
  }

  @override
  bool get hasPendingBackup => _prefs.getBool(_hasPendingBackupKey) ?? false;

  @override
  Future<void> setHasPendingBackup(bool value) async {
    await _prefs.setBool(_hasPendingBackupKey, value);
  }

  @override
  DateTime? get lastBackupAt {
    final raw = _prefs.getString(_lastBackupAtKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  @override
  Future<void> setLastBackupAt(DateTime timestamp) async {
    await _prefs.setString(_lastBackupAtKey, timestamp.toIso8601String());
  }

  @override
  String? get googleAccountEmail => _prefs.getString(_googleEmailKey);

  @override
  Future<void> setGoogleAccountEmail(String? email) async {
    if (email == null || email.trim().isEmpty) {
      await _prefs.remove(_googleEmailKey);
    } else {
      await _prefs.setString(_googleEmailKey, email);
    }
  }

  AppThemeMode getThemeMode() {
    return AppThemeMode.fromStorage(_prefs.getString(themeModeKey));
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    await _prefs.setString(themeModeKey, mode.storageValue);
  }
}
