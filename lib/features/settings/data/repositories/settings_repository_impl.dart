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
          whatsappTemplates: _localDataSource.getWhatsappTemplates(),
          hasPendingBackup: _localDataSource.hasPendingBackup,
          lastBackupAt: _localDataSource.lastBackupAt,
          googleAccountEmail: _localDataSource.googleAccountEmail,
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
}
