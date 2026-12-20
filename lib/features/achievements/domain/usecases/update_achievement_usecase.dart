import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student_achievement.dart';
import '../repositories/achievements_repository.dart';

class UpdateAchievementUseCase {
  const UpdateAchievementUseCase(this._repository);

  final AchievementsRepository _repository;
  static final RegExp _datePattern = RegExp(r'^\d{4}-(0[1-9]|1[0-2])-\d{2}$');

  Future<Result<StudentAchievement>> call(
    StudentAchievement achievement,
  ) async {
    final trimmedDate = achievement.achievedDate.trim();
    if (!_datePattern.hasMatch(trimmedDate)) {
      return const Err(ValidationFailure('تاريخ الإنجاز غير صالح'));
    }
    final cleanRiwayah = _cleanOptional(achievement.riwayah);
    final cleanNotes = _cleanOptional(achievement.notes);
    final normalized = StudentAchievement(
      id: achievement.id,
      studentId: achievement.studentId,
      type: achievement.type,
      achievedDate: trimmedDate,
      riwayah: cleanRiwayah,
      notes: cleanNotes,
      createdAt: achievement.createdAt,
    );
    return _repository.updateAchievement(normalized);
  }

  String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
