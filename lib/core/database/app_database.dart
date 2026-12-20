import 'package:drift/drift.dart';

import 'daos/expenses_dao.dart';
import 'daos/families_dao.dart';
import 'daos/monthly_payments_dao.dart';
import 'daos/payment_plans_dao.dart';
import 'daos/payment_transactions_dao.dart';
import 'daos/schedules_dao.dart';
import 'daos/student_notes_dao.dart';
import 'daos/students_dao.dart';
import 'database_connection.dart';
import 'tables/expenses_table.dart';
import 'tables/families_table.dart';
import 'tables/monthly_payments_table.dart';
import 'tables/payment_plans_table.dart';
import 'tables/payment_transactions_table.dart';
import 'tables/schedules_table.dart';
import 'tables/student_notes_table.dart';
import 'tables/students_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    SchedulesTable,
    FamiliesTable,
    PaymentPlansTable,
    StudentsTable,
    StudentNotesTable,
    MonthlyPaymentsTable,
    PaymentTransactionsTable,
    ExpensesTable,
  ],
  daos: [
    SchedulesDao,
    FamiliesDao,
    PaymentPlansDao,
    StudentsDao,
    StudentNotesDao,
    MonthlyPaymentsDao,
    PaymentTransactionsDao,
    ExpensesDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openKuttabDatabaseConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(monthlyPaymentsTable);
        await m.createTable(paymentTransactionsTable);
        await m.createTable(expensesTable);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
