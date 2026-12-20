import 'package:drift/drift.dart';

import 'schedules_table.dart';

@DataClassName('SessionRow')
class SessionsTable extends Table {
  @override
  String get tableName => 'sessions';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get scheduleId => integer().references(SchedulesTable, #id)();
  TextColumn get date => text().withLength(min: 10, max: 10)();
  TextColumn get status => text().withDefault(const Constant('held'))();
  TextColumn get cancellationReason => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {scheduleId, date},
  ];
}
