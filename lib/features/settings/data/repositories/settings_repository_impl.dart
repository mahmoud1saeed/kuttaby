import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._localDataSource);

  final SettingsLocalDataSource _localDataSource;

  @override
  Future<Result<AppSettings>> getSettings() async {
    try {
      return Success(
        AppSettings(
          kuttabName: _localDataSource.getKuttabName(),
          absenceAlertThreshold: _localDataSource.getAbsenceAlertThreshold(),
          evaluationLevels: _localDataSource.getEvaluationLevels(),
          whatsappTemplates: _localDataSource.getWhatsappTemplates(),
          hasPendingBackup: _localDataSource.hasPendingBackup,
          lastBackupAt: _localDataSource.lastBackupAt,
          googleAccountEmail: _localDataSource.googleAccountEmail,
          themeMode: _localDataSource.getThemeMode(),
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر قراءة الإعدادات'));
    }
  }

  @override
  Future<Result<AppSettings>> updateKuttabName(String name) async {
    try {
      await _localDataSource.setKuttabName(name);
      return await getSettings();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ اسم الكُتّاب'));
    }
  }

  @override
  Future<Result<AppSettings>> updateWhatsappTemplates(
    WhatsAppTemplates templates,
  ) async {
    try {
      await _localDataSource.setWhatsappTemplates(templates);
      return await getSettings();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ قوالب واتساب'));
    }
  }

  @override
  Future<Result<AppSettings>> updateEvaluationLevels(
    List<String> levels,
  ) async {
    try {
      await _localDataSource.setEvaluationLevels(levels);
      return await getSettings();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ مستويات التقييم'));
    }
  }

  @override
  Future<Result<AppSettings>> updateAbsenceAlertThreshold(int threshold) async {
    try {
      await _localDataSource.setAbsenceAlertThreshold(threshold);
      return await getSettings();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ حد تنبيه الغياب'));
    }
  }

  @override
  Future<Result<AppSettings>> updateThemeMode(AppThemeMode themeMode) async {
    try {
      await _localDataSource.setThemeMode(themeMode);
      return await getSettings();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ مظهر التطبيق'));
    }
  }
}
