import '../../../../core/errors/result.dart';
import '../entities/student_achievement.dart';
import '../repositories/achievements_repository.dart';

class GetStudentAchievementsUseCase {
  const GetStudentAchievementsUseCase(this._repository);

  final AchievementsRepository _repository;

  Future<Result<List<StudentAchievement>>> call(int studentId) {
    return _repository.getAchievementsForStudent(studentId);
  }
}
