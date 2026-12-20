import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/note_category.dart';
import '../entities/student_note.dart';
import '../repositories/student_notes_repository.dart';

class CreateStudentNoteUseCase {
  const CreateStudentNoteUseCase(this._repository);

  final StudentNotesRepository _repository;

  Future<Result<StudentNote>> call({
    required int studentId,
    required String content,
    NoteCategory category = NoteCategory.general,
  }) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return const Err(ValidationFailure('نص الملاحظة مطلوب'));
    }

    return _repository.createNote(
      studentId: studentId,
      content: trimmed,
      category: category,
    );
  }
}
