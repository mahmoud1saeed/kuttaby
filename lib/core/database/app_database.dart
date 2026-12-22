import 'package:drift/drift.dart';

import 'daos/attendance_records_dao.dart';
import 'daos/expenses_dao.dart';
import 'daos/families_dao.dart';
import 'daos/monthly_payments_dao.dart';
import 'daos/payment_plans_dao.dart';
import 'daos/payment_transactions_dao.dart';
import 'daos/schedules_dao.dart';
import 'daos/sessions_dao.dart';
import 'daos/student_achievements_dao.dart';
import 'daos/student_notes_dao.dart';
import 'daos/student_progress_dao.dart';
import 'daos/students_dao.dart';
import 'database_connection.dart';
import 'tables/attendance_records_table.dart';
import 'tables/expenses_table.dart';
import 'tables/families_table.dart';
import 'tables/monthly_payments_table.dart';
import 'tables/payment_plans_table.dart';
import 'tables/payment_transactions_table.dart';
import 'tables/schedules_table.dart';
import 'tables/sessions_table.dart';
import 'tables/student_achievements_table.dart';
import 'tables/student_notes_table.dart';
import 'tables/student_progress_table.dart';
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
    StudentProgressTable,
    SessionsTable,
    AttendanceRecordsTable,
    StudentAchievementsTable,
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
    StudentProgressDao,
    SessionsDao,
    AttendanceRecordsDao,
    StudentAchievementsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openKuttabDatabaseConnection());

  @override
  int get schemaVersion => 6;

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
      if (from < 3) {
        await m.createTable(studentProgressTable);
        await m.createTable(sessionsTable);
        await m.createTable(attendanceRecordsTable);
      }
      if (from < 4) {
        await m.createTable(studentAchievementsTable);
      }
      if (from < 5) {
        await m.alterTable(TableMigration(studentsTable));
      }
      if (from < 6) {
        await m.addColumn(familiesTable, familiesTable.discountType);
        await m.addColumn(familiesTable, familiesTable.discountValue);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
