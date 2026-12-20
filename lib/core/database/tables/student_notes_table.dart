import 'package:drift/drift.dart';

import 'students_table.dart';

@DataClassName('StudentNoteRow')
class StudentNotesTable extends Table {
  @override
  String get tableName => 'student_notes';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(StudentsTable, #id)();
  TextColumn get content => text().withLength(min: 1)();
  TextColumn get category => text().withDefault(const Constant('general'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
