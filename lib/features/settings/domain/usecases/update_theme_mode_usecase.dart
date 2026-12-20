import '../../../../core/errors/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateThemeModeUseCase {
  const UpdateThemeModeUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call(AppThemeMode themeMode) {
    return _repository.updateThemeMode(themeMode);
  }
}
