import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class UpdateEvaluationLevelsUseCase {
  const UpdateEvaluationLevelsUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<AppSettings>> call(List<String> levels) async {
    final cleaned = <String>[];
    for (final level in levels) {
      final trimmed = level.trim();
      if (trimmed.isNotEmpty && !cleaned.contains(trimmed)) {
        cleaned.add(trimmed);
      }
    }
    if (cleaned.isEmpty) {
      return const Err(
        ValidationFailure('يجب إضافة مستوى تقييم واحد على الأقل'),
      );
    }
    return _repository.updateEvaluationLevels(cleaned);
  }
}
