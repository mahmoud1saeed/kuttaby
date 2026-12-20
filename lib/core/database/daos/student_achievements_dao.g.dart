// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_achievements_dao.dart';

// ignore_for_file: type=lint
mixin _$StudentAchievementsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  $StudentAchievementsTableTable get studentAchievementsTable =>
      attachedDatabase.studentAchievementsTable;
  StudentAchievementsDaoManager get managers =>
      StudentAchievementsDaoManager(this);
}

class StudentAchievementsDaoManager {
  final _$StudentAchievementsDaoMixin _db;
  StudentAchievementsDaoManager(this._db);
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
  $$StudentAchievementsTableTableTableManager get studentAchievementsTable =>
      $$StudentAchievementsTableTableTableManager(
        _db.attachedDatabase,
        _db.studentAchievementsTable,
      );
}
