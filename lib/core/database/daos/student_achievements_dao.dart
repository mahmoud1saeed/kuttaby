import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/student_achievements_table.dart';

part 'student_achievements_dao.g.dart';

@DriftAccessor(tables: [StudentAchievementsTable])
class StudentAchievementsDao extends DatabaseAccessor<AppDatabase>
    with _$StudentAchievementsDaoMixin {
  StudentAchievementsDao(super.db);

  Future<List<StudentAchievementRow>> getAchievementsForStudent(int studentId) {
    return (select(studentAchievementsTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.achievedDate),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<List<StudentAchievementRow>> getAllAchievements({
    String? type,
    String? riwayah,
  }) {
    final stmt = select(studentAchievementsTable);
    if (type != null && type.trim().isNotEmpty) {
      stmt.where((t) => t.type.equals(type.trim()));
    }
    if (riwayah != null && riwayah.trim().isNotEmpty) {
      stmt.where((t) => t.riwayah.equals(riwayah.trim()));
    }
    stmt.orderBy([
      (t) => OrderingTerm.desc(t.achievedDate),
      (t) => OrderingTerm.desc(t.id),
    ]);
    return stmt.get();
  }

  Future<StudentAchievementRow?> getAchievementById(int id) {
    return (select(
      studentAchievementsTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertAchievement(StudentAchievementsTableCompanion entry) {
    return into(studentAchievementsTable).insert(entry);
  }

  Future<bool> updateAchievement(StudentAchievementsTableCompanion entry) {
    return update(studentAchievementsTable).replace(entry);
  }

  Future<int> deleteAchievement(int id) {
    return (delete(
      studentAchievementsTable,
    )..where((t) => t.id.equals(id))).go();
  }
}
