import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/families_table.dart';
import '../tables/schedules_table.dart';
import '../tables/students_table.dart';

part 'students_dao.g.dart';

@DriftAccessor(tables: [StudentsTable, SchedulesTable, FamiliesTable])
class StudentsDao extends DatabaseAccessor<AppDatabase>
    with _$StudentsDaoMixin {
  StudentsDao(super.db);

  Future<List<StudentRow>> getStudents({
    String? query,
    int? scheduleId,
    bool? isActive,
  }) {
    final stmt = select(studentsTable);

    if (scheduleId != null) {
      stmt.where((t) => t.scheduleId.equals(scheduleId));
    }
    if (isActive != null) {
      stmt.where((t) => t.isActive.equals(isActive));
    }
    final trimmed = query?.trim();
    if (trimmed != null && trimmed.isNotEmpty) {
      final pattern = '%$trimmed%';
      stmt.where((t) => t.name.like(pattern) | t.phone.like(pattern));
    }

    stmt.orderBy([
      (t) => OrderingTerm.desc(t.isActive),
      (t) => OrderingTerm.asc(t.name),
    ]);
    return stmt.get();
  }

  Future<StudentRow?> getStudentById(int id) {
    return (select(
      studentsTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<StudentRow>> getSiblings({
    required int familyId,
    required int excludeStudentId,
  }) {
    return (select(studentsTable)
          ..where(
            (t) =>
                t.familyId.equals(familyId) & t.id.isNotValue(excludeStudentId),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.isActive),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  Future<int> insertStudent(StudentsTableCompanion entry) {
    return into(studentsTable).insert(entry);
  }

  Future<bool> updateStudent(StudentsTableCompanion entry) {
    return update(studentsTable).replace(entry);
  }

  Future<int> transferStudentSchedule({
    required int studentId,
    required int? newScheduleId,
  }) {
    return (update(studentsTable)..where((t) => t.id.equals(studentId))).write(
      StudentsTableCompanion(scheduleId: Value(newScheduleId)),
    );
  }

  Future<int> archiveStudent(int studentId, DateTime archivedAt) {
    return (update(studentsTable)..where((t) => t.id.equals(studentId))).write(
      StudentsTableCompanion(
        isActive: const Value(false),
        archivedAt: Value(archivedAt),
      ),
    );
  }

  Future<int> restoreStudent(int studentId) {
    return (update(studentsTable)..where((t) => t.id.equals(studentId))).write(
      const StudentsTableCompanion(
        isActive: Value(true),
        archivedAt: Value(null),
      ),
    );
  }

  Future<int> deleteStudent(int studentId) {
    return db.transaction(() async {
      final paymentRows = await (db.select(
        db.monthlyPaymentsTable,
      )..where((t) => t.studentId.equals(studentId))).get();
      final paymentIds = paymentRows.map((p) => p.id).toList();
      if (paymentIds.isNotEmpty) {
        await (db.delete(
          db.paymentTransactionsTable,
        )..where((t) => t.monthlyPaymentId.isIn(paymentIds))).go();
      }
      await (db.delete(
        db.monthlyPaymentsTable,
      )..where((t) => t.studentId.equals(studentId))).go();
      await (db.delete(
        db.attendanceRecordsTable,
      )..where((t) => t.studentId.equals(studentId))).go();
      await (db.delete(
        db.studentNotesTable,
      )..where((t) => t.studentId.equals(studentId))).go();
      await (db.delete(
        db.studentProgressTable,
      )..where((t) => t.studentId.equals(studentId))).go();
      await (db.delete(
        db.studentAchievementsTable,
      )..where((t) => t.studentId.equals(studentId))).go();
      return (db.delete(
        studentsTable,
      )..where((t) => t.id.equals(studentId))).go();
    });
  }
}
