import '../../../../core/errors/result.dart';
import '../entities/student_progress.dart';
import '../repositories/student_progress_repository.dart';

class GetStudentProgressUseCase {
  const GetStudentProgressUseCase(this._repository);

  final StudentProgressRepository _repository;

  Future<Result<List<StudentProgress>>> call(int studentId) {
    return _repository.getProgressForStudent(studentId);
  }
}
