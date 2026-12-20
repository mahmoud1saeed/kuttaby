import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/student_notes_table.dart';

part 'student_notes_dao.g.dart';

@DriftAccessor(tables: [StudentNotesTable])
class StudentNotesDao extends DatabaseAccessor<AppDatabase>
    with _$StudentNotesDaoMixin {
  StudentNotesDao(super.db);

  Future<List<StudentNoteRow>> getNotesForStudent(int studentId) {
    return (select(studentNotesTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
  }

  Future<List<StudentNoteRow>> getLatestNotes({int limit = 5}) {
    return (select(studentNotesTable)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
          ..limit(limit))
        .get();
  }

  Future<StudentNoteRow?> getNoteById(int id) {
    return (select(
      studentNotesTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertNote(StudentNotesTableCompanion entry) {
    return into(studentNotesTable).insert(entry);
  }

  Future<bool> updateNote(StudentNotesTableCompanion entry) {
    return update(studentNotesTable).replace(entry);
  }

  Future<int> deleteNote(int id) {
    return (delete(studentNotesTable)..where((t) => t.id.equals(id))).go();
  }
}
