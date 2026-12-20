import '../../../../core/errors/result.dart';
import '../entities/achievement_type.dart';
import '../entities/distinguished_student.dart';
import '../repositories/achievements_repository.dart';

class GetDistinguishedStudentsUseCase {
  const GetDistinguishedStudentsUseCase(this._repository);

  final AchievementsRepository _repository;

  Future<Result<List<DistinguishedStudent>>> call({
    AchievementType? type,
    String? riwayah,
  }) {
    final trimmed = riwayah?.trim();
    return _repository.getDistinguishedStudents(
      type: type,
      riwayah: (trimmed == null || trimmed.isEmpty) ? null : trimmed,
    );
  }
}
