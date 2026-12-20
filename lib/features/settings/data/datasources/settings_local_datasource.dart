import 'package:shared_preferences/shared_preferences.dart';

class SettingsLocalDataSource {
  const SettingsLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static const String _kuttabNameKey = 'kuttab_name';
  static const String _absenceThresholdKey = 'absence_alert_threshold';

  String getKuttabName() => _prefs.getString(_kuttabNameKey) ?? 'كُتّابي';

  Future<void> setKuttabName(String name) async {
    await _prefs.setString(_kuttabNameKey, name);
  }

  int getAbsenceAlertThreshold() => _prefs.getInt(_absenceThresholdKey) ?? 3;
}
