import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateKuttabNameUseCase {
  const UpdateKuttabNameUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return const Err(ValidationFailure('اسم الكُتّاب مطلوب'));
    }
    return _repository.updateKuttabName(trimmed);
  }
}
