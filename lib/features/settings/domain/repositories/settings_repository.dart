import '../../../../core/errors/result.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../entities/app_settings.dart';

abstract class SettingsRepository {
  Future<Result<AppSettings>> getSettings();

  Future<Result<AppSettings>> updateKuttabName(String name);

  Future<Result<AppSettings>> updateWhatsappTemplates(
    WhatsAppTemplates templates,
  );

  Future<Result<AppSettings>> updateEvaluationLevels(List<String> levels);

  Future<Result<AppSettings>> updateAbsenceAlertThreshold(int threshold);

  Future<Result<AppSettings>> updateThemeMode(AppThemeMode themeMode);
}
