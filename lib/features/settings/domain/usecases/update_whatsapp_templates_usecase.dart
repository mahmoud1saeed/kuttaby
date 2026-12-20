import '../../../../core/errors/result.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateWhatsappTemplatesUseCase {
  const UpdateWhatsappTemplatesUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call(WhatsAppTemplates templates) {
    return _repository.updateWhatsappTemplates(templates);
  }
}
