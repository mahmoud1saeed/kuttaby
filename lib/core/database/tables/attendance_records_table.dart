import 'package:drift/drift.dart';

import 'schedules_table.dart';
import 'sessions_table.dart';
import 'students_table.dart';

@DataClassName('AttendanceRecordRow')
class AttendanceRecordsTable extends Table {
  @override
  String get tableName => 'attendance_records';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(StudentsTable, #id)();
  IntColumn get scheduleId => integer().references(SchedulesTable, #id)();
  IntColumn get sessionId => integer().references(SessionsTable, #id)();
  TextColumn get date => text().withLength(min: 10, max: 10)();
  TextColumn get status => text().withDefault(const Constant('present'))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {studentId, sessionId},
  ];
}
