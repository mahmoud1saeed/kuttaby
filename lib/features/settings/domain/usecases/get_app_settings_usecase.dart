import '../../../../core/errors/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class GetAppSettingsUseCase {
  const GetAppSettingsUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call() => _repository.getSettings();
}
