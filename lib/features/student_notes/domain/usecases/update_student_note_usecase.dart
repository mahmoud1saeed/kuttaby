import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student_note.dart';
import '../repositories/student_notes_repository.dart';

class UpdateStudentNoteUseCase {
  const UpdateStudentNoteUseCase(this._repository);

  final StudentNotesRepository _repository;

  Future<Result<StudentNote>> call(StudentNote note) async {
    final trimmed = note.content.trim();
    if (trimmed.isEmpty) {
      return const Err(ValidationFailure('نص الملاحظة مطلوب'));
    }

    return _repository.updateNote(note.copyWith(content: trimmed));
  }
}
