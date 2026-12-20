import '../../../../core/errors/result.dart';
import '../entities/achievement_type.dart';
import '../entities/distinguished_student.dart';
import '../entities/student_achievement.dart';

abstract class AchievementsRepository {
  Future<Result<List<StudentAchievement>>> getAchievementsForStudent(
    int studentId,
  );

  Future<Result<List<StudentAchievement>>> getAllAchievements({
    AchievementType? type,
    String? riwayah,
  });

  Future<Result<List<DistinguishedStudent>>> getDistinguishedStudents({
    AchievementType? type,
    String? riwayah,
  });

  Future<Result<StudentAchievement>> addAchievement({
    required int studentId,
    required AchievementType type,
    required String achievedDate,
    String? riwayah,
    String? notes,
  });

  Future<Result<StudentAchievement>> updateAchievement(
    StudentAchievement achievement,
  );

  Future<Result<void>> deleteAchievement(int id);
}
