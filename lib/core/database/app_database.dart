import 'package:drift/drift.dart';

import 'daos/families_dao.dart';
import 'daos/payment_plans_dao.dart';
import 'daos/schedules_dao.dart';
import 'daos/student_notes_dao.dart';
import 'daos/students_dao.dart';
import 'database_connection.dart';
import 'tables/families_table.dart';
import 'tables/payment_plans_table.dart';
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
  ],
  daos: [
    SchedulesDao,
    FamiliesDao,
    PaymentPlansDao,
    StudentsDao,
    StudentNotesDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openKuttabDatabaseConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
