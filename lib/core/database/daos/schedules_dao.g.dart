// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedules_dao.dart';

// ignore_for_file: type=lint
mixin _$SchedulesDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  SchedulesDaoManager get managers => SchedulesDaoManager(this);
}

class SchedulesDaoManager {
  final _$SchedulesDaoMixin _db;
  SchedulesDaoManager(this._db);
  $$SchedulesTableTableTableManager get schedulesTable =>
      $$SchedulesTableTableTableManager(
        _db.attachedDatabase,
        _db.schedulesTable,
      );
}
