import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/student_achievement.dart';

abstract final class StudentAchievementMapper {
  static StudentAchievement fromRow(StudentAchievementRow row) {
    return StudentAchievement(
      id: row.id,
      studentId: row.studentId,
      type: AchievementType.fromValue(row.type),
      riwayah: row.riwayah,
      achievedDate: row.achievedDate,
      notes: row.notes,
      createdAt: row.createdAt,
    );
  }

  static StudentAchievementsTableCompanion toInsertCompanion({
    required int studentId,
    required AchievementType type,
    required String achievedDate,
    String? riwayah,
    String? notes,
  }) {
    return StudentAchievementsTableCompanion.insert(
      studentId: studentId,
      type: type.value,
      riwayah: Value(riwayah),
      achievedDate: achievedDate,
      notes: Value(notes),
    );
  }

  static StudentAchievementsTableCompanion toUpdateCompanion(
    StudentAchievement achievement,
  ) {
    return StudentAchievementsTableCompanion(
      id: Value(achievement.id),
      studentId: Value(achievement.studentId),
      type: Value(achievement.type.value),
      riwayah: Value(achievement.riwayah),
      achievedDate: Value(achievement.achievedDate),
      notes: Value(achievement.notes),
      createdAt: Value(achievement.createdAt),
    );
  }
}
