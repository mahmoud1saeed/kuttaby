import '../../../../core/errors/result.dart';
import '../entities/student_note.dart';
import '../repositories/student_notes_repository.dart';

class GetStudentNotesUseCase {
  const GetStudentNotesUseCase(this._repository);

  final StudentNotesRepository _repository;

  Future<Result<List<StudentNote>>> call(int studentId) {
    return _repository.getNotesForStudent(studentId);
  }
}
