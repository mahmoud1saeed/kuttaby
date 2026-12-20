import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/attendance_records_table.dart';

part 'attendance_records_dao.g.dart';

@DriftAccessor(tables: [AttendanceRecordsTable])
class AttendanceRecordsDao extends DatabaseAccessor<AppDatabase>
    with _$AttendanceRecordsDaoMixin {
  AttendanceRecordsDao(super.db);

  Future<List<AttendanceRecordRow>> getRecordsForSession(int sessionId) {
    return (select(
      attendanceRecordsTable,
    )..where((t) => t.sessionId.equals(sessionId))).get();
  }

  Future<List<AttendanceRecordRow>> getRecordsForStudentInMonth(
    int studentId,
    String monthYear,
  ) {
    return (select(attendanceRecordsTable)
          ..where(
            (t) => t.studentId.equals(studentId) & t.date.like('$monthYear-%'),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.date),
            (t) => OrderingTerm.desc(t.sessionId),
          ]))
        .get();
  }

  Future<List<AttendanceRecordRow>> getAllRecords() {
    return (select(attendanceRecordsTable)..orderBy([
          (t) => OrderingTerm.desc(t.date),
          (t) => OrderingTerm.desc(t.sessionId),
        ]))
        .get();
  }

  Future<int> insertRecord(AttendanceRecordsTableCompanion entry) {
    return into(attendanceRecordsTable).insert(entry);
  }

  Future<void> upsertRecordForSession(
    AttendanceRecordsTableCompanion entry,
  ) async {
    await into(attendanceRecordsTable).insert(
      entry,
      onConflict: DoUpdate(
        (_) => AttendanceRecordsTableCompanion(
          status: entry.status,
          date: entry.date,
          scheduleId: entry.scheduleId,
        ),
        target: [
          attendanceRecordsTable.studentId,
          attendanceRecordsTable.sessionId,
        ],
      ),
    );
  }
}
