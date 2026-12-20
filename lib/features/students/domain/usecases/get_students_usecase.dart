import '../../../../core/errors/result.dart';
import '../entities/student.dart';
import '../entities/student_filter.dart';
import '../repositories/students_repository.dart';

class GetStudentsUseCase {
  const GetStudentsUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<List<Student>>> call(StudentFilter filter) {
    return _repository.getStudents(filter);
  }
}
