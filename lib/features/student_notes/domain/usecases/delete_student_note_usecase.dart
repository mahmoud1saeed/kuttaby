import '../../../../core/errors/result.dart';
import '../repositories/student_notes_repository.dart';

class DeleteStudentNoteUseCase {
  const DeleteStudentNoteUseCase(this._repository);

  final StudentNotesRepository _repository;

  Future<Result<void>> call(int noteId) {
    return _repository.deleteNote(noteId);
  }
}
