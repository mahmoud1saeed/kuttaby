import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/schedules_table.dart';

part 'schedules_dao.g.dart';

@DriftAccessor(tables: [SchedulesTable])
class SchedulesDao extends DatabaseAccessor<AppDatabase>
    with _$SchedulesDaoMixin {
  SchedulesDao(super.db);

  Future<List<ScheduleRow>> getAllSchedules() {
    return (select(schedulesTable)..orderBy([
          (t) => OrderingTerm.desc(t.isActive),
          (t) => OrderingTerm.asc(t.name),
        ]))
        .get();
  }

  Future<List<ScheduleRow>> getActiveSchedules() {
    return (select(schedulesTable)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<ScheduleRow?> getScheduleById(int id) {
    return (select(
      schedulesTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertSchedule(SchedulesTableCompanion entry) {
    return into(schedulesTable).insert(entry);
  }

  Future<bool> updateSchedule(SchedulesTableCompanion entry) {
    return update(schedulesTable).replace(entry);
  }

  Future<int> setScheduleActive(int id, {required bool isActive}) {
    return (update(schedulesTable)..where((t) => t.id.equals(id))).write(
      SchedulesTableCompanion(isActive: Value(isActive)),
    );
  }

  Future<int> deleteSchedule(int scheduleId) {
    return db.transaction(() async {
      await (db.update(db.studentsTable)
            ..where((t) => t.scheduleId.equals(scheduleId)))
          .write(const StudentsTableCompanion(scheduleId: Value(null)));
      await (db.delete(
        db.attendanceRecordsTable,
      )..where((t) => t.scheduleId.equals(scheduleId))).go();
      await (db.delete(
        db.sessionsTable,
      )..where((t) => t.scheduleId.equals(scheduleId))).go();
      return (db.delete(
        schedulesTable,
      )..where((t) => t.id.equals(scheduleId))).go();
    });
  }
}
