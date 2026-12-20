// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_notes_dao.dart';

// ignore_for_file: type=lint
mixin _$StudentNotesDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  $StudentNotesTableTable get studentNotesTable =>
      attachedDatabase.studentNotesTable;
  StudentNotesDaoManager get managers => StudentNotesDaoManager(this);
}

class StudentNotesDaoManager {
  final _$StudentNotesDaoMixin _db;
  StudentNotesDaoManager(this._db);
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
  $$StudentNotesTableTableTableManager get studentNotesTable =>
      $$StudentNotesTableTableTableManager(
        _db.attachedDatabase,
        _db.studentNotesTable,
      );
}
