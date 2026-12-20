import 'package:drift/drift.dart';

@DataClassName('PaymentPlanRow')
class PaymentPlansTable extends Table {
  @override
  String get tableName => 'payment_plans';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  RealColumn get defaultAmount => real()();
  IntColumn get daysPerWeek => integer().nullable()();
  TextColumn get description => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
