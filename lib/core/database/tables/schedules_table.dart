import 'package:drift/drift.dart';

@DataClassName('ScheduleRow')
class SchedulesTable extends Table {
  @override
  String get tableName => 'schedules';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get category => text()();
  TextColumn get days => text()();
  TextColumn get startTime => text()();
  TextColumn get endTime => text()();
  TextColumn get description => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
