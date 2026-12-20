import '../../../../core/errors/result.dart';
import '../entities/achievement_type.dart';
import '../entities/student_achievement.dart';
import '../repositories/achievements_repository.dart';

class GetAllAchievementsUseCase {
  const GetAllAchievementsUseCase(this._repository);

  final AchievementsRepository _repository;

  Future<Result<List<StudentAchievement>>> call({
    AchievementType? type,
    String? riwayah,
  }) {
    return _repository.getAllAchievements(type: type, riwayah: riwayah);
  }
}
