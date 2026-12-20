import 'package:drift/drift.dart';

import 'students_table.dart';

@DataClassName('MonthlyPaymentRow')
class MonthlyPaymentsTable extends Table {
  @override
  String get tableName => 'monthly_payments';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(StudentsTable, #id)();
  TextColumn get monthYear => text().withLength(min: 7, max: 7)();
  RealColumn get baseAmount => real()();
  RealColumn get discountAmount => real().withDefault(const Constant(0))();
  RealColumn get requiredAmount => real()();
  RealColumn get paidAmount => real().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('unpaid'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {studentId, monthYear},
  ];
}
