// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_records_dao.dart';

// ignore_for_file: type=lint
mixin _$AttendanceRecordsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  $SessionsTableTable get sessionsTable => attachedDatabase.sessionsTable;
  $AttendanceRecordsTableTable get attendanceRecordsTable =>
      attachedDatabase.attendanceRecordsTable;
  AttendanceRecordsDaoManager get managers => AttendanceRecordsDaoManager(this);
}

class AttendanceRecordsDaoManager {
  final _$AttendanceRecordsDaoMixin _db;
  AttendanceRecordsDaoManager(this._db);
  $$SchedulesTableTableTableManager get schedulesTable =>
      $$SchedulesTableTableTableManager(
        _db.attachedDatabase,
        _db.schedulesTable,
      );
  $$PaymentPlansTableTableTableManager get paymentPlansTable =>
      $$PaymentPlansTableTableTableManager(
        _db.attachedDatabase,
        _db.paymentPlansTable,
      );
  $$FamiliesTableTableTableManager get familiesTable =>
      $$FamiliesTableTableTableManager(_db.attachedDatabase, _db.familiesTable);
  $$StudentsTableTableTableManager get studentsTable =>
      $$StudentsTableTableTableManager(_db.attachedDatabase, _db.studentsTable);
  $$SessionsTableTableTableManager get sessionsTable =>
      $$SessionsTableTableTableManager(_db.attachedDatabase, _db.sessionsTable);
  $$AttendanceRecordsTableTableTableManager get attendanceRecordsTable =>
      $$AttendanceRecordsTableTableTableManager(
        _db.attachedDatabase,
        _db.attendanceRecordsTable,
      );
}
