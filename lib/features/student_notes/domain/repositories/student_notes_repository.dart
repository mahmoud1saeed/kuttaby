import '../../../../core/errors/result.dart';
import '../entities/note_category.dart';
import '../entities/student_note.dart';

abstract class StudentNotesRepository {
  Future<Result<List<StudentNote>>> getNotesForStudent(int studentId);

  Future<Result<List<StudentNote>>> getLatestNotes({int limit = 5});

  Future<Result<StudentNote>> createNote({
    required int studentId,
    required String content,
    NoteCategory category = NoteCategory.general,
  });

  Future<Result<StudentNote>> updateNote(StudentNote note);

  Future<Result<void>> deleteNote(int noteId);
}
