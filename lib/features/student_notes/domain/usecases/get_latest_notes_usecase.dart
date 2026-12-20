import '../../../../core/errors/result.dart';
import '../entities/student_note.dart';
import '../repositories/student_notes_repository.dart';

class GetLatestNotesUseCase {
  const GetLatestNotesUseCase(this._repository);

  final StudentNotesRepository _repository;

  Future<Result<List<StudentNote>>> call({int limit = 5}) {
    return _repository.getLatestNotes(limit: limit);
  }
}
