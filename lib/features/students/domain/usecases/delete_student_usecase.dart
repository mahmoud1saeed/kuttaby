import '../../../../core/errors/result.dart';
import '../repositories/students_repository.dart';

class DeleteStudentUseCase {
  const DeleteStudentUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<void>> call(int studentId) {
    return _repository.deleteStudent(studentId);
  }
}
