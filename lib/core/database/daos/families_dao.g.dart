// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'families_dao.dart';

// ignore_for_file: type=lint
mixin _$FamiliesDaoMixin on DatabaseAccessor<AppDatabase> {
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  FamiliesDaoManager get managers => FamiliesDaoManager(this);
}

class FamiliesDaoManager {
  final _$FamiliesDaoMixin _db;
  FamiliesDaoManager(this._db);
  $$FamiliesTableTableTableManager get familiesTable =>
      $$FamiliesTableTableTableManager(_db.attachedDatabase, _db.familiesTable);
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
  $$StudentsTableTableTableManager get studentsTable =>
      $$StudentsTableTableTableManager(_db.attachedDatabase, _db.studentsTable);
}
