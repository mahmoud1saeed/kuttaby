import '../../../../core/errors/result.dart';
import '../repositories/achievements_repository.dart';

class DeleteAchievementUseCase {
  const DeleteAchievementUseCase(this._repository);

  final AchievementsRepository _repository;

  Future<Result<void>> call(int id) {
    return _repository.deleteAchievement(id);
  }
}
