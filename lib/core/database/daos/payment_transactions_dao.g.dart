// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_transactions_dao.dart';

// ignore_for_file: type=lint
mixin _$PaymentTransactionsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SchedulesTableTable get schedulesTable => attachedDatabase.schedulesTable;
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  $FamiliesTableTable get familiesTable => attachedDatabase.familiesTable;
  $StudentsTableTable get studentsTable => attachedDatabase.studentsTable;
  $MonthlyPaymentsTableTable get monthlyPaymentsTable =>
      attachedDatabase.monthlyPaymentsTable;
  $PaymentTransactionsTableTable get paymentTransactionsTable =>
      attachedDatabase.paymentTransactionsTable;
  PaymentTransactionsDaoManager get managers =>
      PaymentTransactionsDaoManager(this);
}

class PaymentTransactionsDaoManager {
  final _$PaymentTransactionsDaoMixin _db;
  PaymentTransactionsDaoManager(this._db);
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
  $$MonthlyPaymentsTableTableTableManager get monthlyPaymentsTable =>
      $$MonthlyPaymentsTableTableTableManager(
        _db.attachedDatabase,
        _db.monthlyPaymentsTable,
      );
  $$PaymentTransactionsTableTableTableManager get paymentTransactionsTable =>
      $$PaymentTransactionsTableTableTableManager(
        _db.attachedDatabase,
        _db.paymentTransactionsTable,
      );
}
