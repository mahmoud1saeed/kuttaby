import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/achievement_type.dart';
import '../entities/student_achievement.dart';
import '../repositories/achievements_repository.dart';

class AddAchievementUseCase {
  const AddAchievementUseCase(this._repository);

  final AchievementsRepository _repository;
  static final RegExp _datePattern = RegExp(r'^\d{4}-(0[1-9]|1[0-2])-\d{2}$');

  Future<Result<StudentAchievement>> call({
    required int studentId,
    required AchievementType type,
    required String achievedDate,
    String? riwayah,
    String? notes,
  }) async {
    final trimmedDate = achievedDate.trim();
    if (!_datePattern.hasMatch(trimmedDate)) {
      return const Err(ValidationFailure('تاريخ الإنجاز غير صالح'));
    }
    final cleanRiwayah = _cleanOptional(riwayah);
    final cleanNotes = _cleanOptional(notes);
    return _repository.addAchievement(
      studentId: studentId,
      type: type,
      achievedDate: trimmedDate,
      riwayah: cleanRiwayah,
      notes: cleanNotes,
    );
  }

  String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
