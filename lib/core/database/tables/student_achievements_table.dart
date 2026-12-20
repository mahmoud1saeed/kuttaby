import 'package:drift/drift.dart';

import 'students_table.dart';

@DataClassName('StudentAchievementRow')
class StudentAchievementsTable extends Table {
  @override
  String get tableName => 'student_achievements';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().references(StudentsTable, #id)();
  TextColumn get type => text()();
  TextColumn get riwayah => text().nullable()();
  TextColumn get achievedDate => text().withLength(min: 10, max: 10)();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
