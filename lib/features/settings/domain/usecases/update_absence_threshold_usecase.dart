import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateAbsenceThresholdUseCase {
  const UpdateAbsenceThresholdUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call(int threshold) async {
    if (threshold < 1 || threshold > 30) {
      return const Err(
        ValidationFailure('حد تنبيه الغياب يجب أن يكون بين 1 و 30 حصة'),
      );
    }
    return _repository.updateAbsenceAlertThreshold(threshold);
  }
}
