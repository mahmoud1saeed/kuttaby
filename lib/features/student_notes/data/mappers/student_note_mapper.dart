import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/note_category.dart';
import '../../domain/entities/student_note.dart';

abstract final class StudentNoteMapper {
  static StudentNote toEntity(StudentNoteRow row) {
    return StudentNote(
      id: row.id,
      studentId: row.studentId,
      content: row.content,
      category: NoteCategory.fromValue(row.category),
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static StudentNotesTableCompanion toInsertCompanion({
    required int studentId,
    required String content,
    required NoteCategory category,
    required DateTime now,
  }) {
    return StudentNotesTableCompanion.insert(
      studentId: studentId,
      content: content,
      category: Value(category.value),
      createdAt: Value(now),
      updatedAt: Value(now),
    );
  }

  static StudentNotesTableCompanion toUpdateCompanion(
    StudentNote note,
    DateTime updatedAt,
  ) {
    return StudentNotesTableCompanion(
      id: Value(note.id),
      studentId: Value(note.studentId),
      content: Value(note.content),
      category: Value(note.category.value),
      createdAt: Value(note.createdAt),
      updatedAt: Value(updatedAt),
    );
  }
}
