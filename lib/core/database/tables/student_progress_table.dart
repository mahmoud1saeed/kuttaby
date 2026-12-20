import 'package:drift/drift.dart';

import 'students_table.dart';

@DataClassName('StudentProgressRow')
class StudentProgressTable extends Table {
  @override
  String get tableName => 'student_progress';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(StudentsTable, #id)();
  TextColumn get date => text().withLength(min: 10, max: 10)();
  TextColumn get memorizationLevel => text().nullable()();
  TextColumn get tajweedLevel => text().nullable()();
  TextColumn get readingLevel => text().nullable()();
  TextColumn get behaviorLevel => text().nullable()();
  TextColumn get strengths => text().nullable()();
  TextColumn get improvementAreas => text().nullable()();
  TextColumn get notes => text().nullable()();
}
