// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress_dao.dart';

// ignore_for_file: type=lint
mixin _$StudentProgressDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  $StudentProgressTableTable get studentProgressTable =>
      attachedDatabase.studentProgressTable;
  StudentProgressDaoManager get managers => StudentProgressDaoManager(this);
}

class StudentProgressDaoManager {
  final _$StudentProgressDaoMixin _db;
  StudentProgressDaoManager(this._db);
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
  $$StudentProgressTableTableTableManager get studentProgressTable =>
      $$StudentProgressTableTableTableManager(
        _db.attachedDatabase,
        _db.studentProgressTable,
      );
}
