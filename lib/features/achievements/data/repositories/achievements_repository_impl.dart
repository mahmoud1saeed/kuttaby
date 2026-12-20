import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/distinguished_student.dart';
import '../../domain/entities/student_achievement.dart';
import '../../domain/repositories/achievements_repository.dart';
import '../datasources/achievements_local_datasource.dart';
import '../mappers/student_achievement_mapper.dart';

class AchievementsRepositoryImpl implements AchievementsRepository {
  const AchievementsRepositoryImpl(this._localDataSource);

  final AchievementsLocalDataSource _localDataSource;

  @override
  Future<Result<List<StudentAchievement>>> getAchievementsForStudent(
    int studentId,
  ) async {
    try {
      final rows = await _localDataSource.getAchievementsForStudent(studentId);
      return Success(rows.map(StudentAchievementMapper.fromRow).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل سجل الختمات والإجازات'));
    }
  }

  @override
  Future<Result<List<StudentAchievement>>> getAllAchievements({
    AchievementType? type,
    String? riwayah,
  }) async {
    try {
      final rows = await _localDataSource.getAllAchievements(
        type: type?.value,
        riwayah: riwayah,
      );
      return Success(rows.map(StudentAchievementMapper.fromRow).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل الختمات والإجازات'));
    }
  }

  @override
  Future<Result<List<DistinguishedStudent>>> getDistinguishedStudents({
    AchievementType? type,
    String? riwayah,
  }) async {
    try {
      final rows = await _localDataSource.getAllAchievements(
        type: type?.value,
        riwayah: riwayah,
      );
      if (rows.isEmpty) return const Success([]);

      final students = await _localDataSource.getAllStudents();
      final schedules = await _localDataSource.getAllSchedules();
      final studentById = {for (final s in students) s.id: s};
      final scheduleById = {for (final s in schedules) s.id: s.name};

      final grouped = <int, List<StudentAchievement>>{};
      for (final row in rows) {
        grouped
            .putIfAbsent(row.studentId, () => [])
            .add(StudentAchievementMapper.fromRow(row));
      }

      final result = <DistinguishedStudent>[];
      for (final entry in grouped.entries) {
        final student = studentById[entry.key];
        if (student == null) continue;
        result.add(
          DistinguishedStudent(
            studentId: student.id,
            studentName: student.name,
            scheduleId: student.scheduleId,
            scheduleName: student.scheduleId == null
                ? 'بدون ميعاد'
                : (scheduleById[student.scheduleId!] ?? 'غير محدد'),
            isActive: student.isActive,
            achievements: entry.value,
          ),
        );
      }
      result.sort((a, b) => a.studentName.compareTo(b.studentName));
      return Success(result);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل قائمة الخاتمين والمجازين'));
    }
  }

  @override
  Future<Result<StudentAchievement>> addAchievement({
    required int studentId,
    required AchievementType type,
    required String achievedDate,
    String? riwayah,
    String? notes,
  }) async {
    try {
      final id = await _localDataSource.insertAchievement(
        StudentAchievementMapper.toInsertCompanion(
          studentId: studentId,
          type: type,
          achievedDate: achievedDate,
          riwayah: riwayah,
          notes: notes,
        ),
      );
      final row = await _localDataSource.getAchievementById(id);
      if (row == null) {
        return const Err(DatabaseFailure('تعذر قراءة الإنجاز بعد حفظه'));
      }
      return Success(StudentAchievementMapper.fromRow(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ الإنجاز'));
    }
  }

  @override
  Future<Result<StudentAchievement>> updateAchievement(
    StudentAchievement achievement,
  ) async {
    try {
      final updated = await _localDataSource.updateAchievement(
        StudentAchievementMapper.toUpdateCompanion(achievement),
      );
      return updated
          ? Success(achievement)
          : const Err(NotFoundFailure('الإنجاز غير موجود'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث الإنجاز'));
    }
  }

  @override
  Future<Result<void>> deleteAchievement(int id) async {
    try {
      final deleted = await _localDataSource.deleteAchievement(id);
      return deleted == 0
          ? const Err(NotFoundFailure('الإنجاز غير موجود'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف الإنجاز'));
    }
  }
}
