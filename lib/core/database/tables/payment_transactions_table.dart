import 'package:drift/drift.dart';

import 'monthly_payments_table.dart';

@DataClassName('PaymentTransactionRow')
class PaymentTransactionsTable extends Table {
  @override
  String get tableName => 'payment_transactions';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthlyPaymentId =>
      integer().references(MonthlyPaymentsTable, #id)();
  TextColumn get batchId => text().nullable()();
  RealColumn get amount => real()();
  DateTimeColumn get paidAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get notes => text().nullable()();
}
