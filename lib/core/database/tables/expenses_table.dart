import 'package:drift/drift.dart';

@DataClassName('ExpenseRow')
class ExpensesTable extends Table {
  @override
  String get tableName => 'expenses';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 160)();
  RealColumn get amount => real()();
  TextColumn get category => text().withDefault(const Constant('supplies'))();
  TextColumn get date => text().withLength(min: 10, max: 10)();
  TextColumn get notes => text().nullable()();
}
