import 'package:drift/drift.dart';

import 'families_table.dart';
import 'payment_plans_table.dart';
import 'schedules_table.dart';

@DataClassName('StudentRow')
class StudentsTable extends Table {
  @override
  String get tableName => 'students';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  DateTimeColumn get birthDate => dateTime().nullable()();
  TextColumn get phone => text().nullable()();
  IntColumn get scheduleId =>
      integer().nullable().references(SchedulesTable, #id)();
  IntColumn get planId =>
      integer().nullable().references(PaymentPlansTable, #id)();
  IntColumn get familyId =>
      integer().nullable().references(FamiliesTable, #id)();
  TextColumn get feeType => text().withDefault(const Constant('plan'))();
  RealColumn get customAmount => real().nullable()();
  TextColumn get discountType => text().nullable()();
  RealColumn get discountValue => real().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}
