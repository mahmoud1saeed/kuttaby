import '../../../../core/errors/result.dart';
import '../entities/student_profile.dart';
import '../repositories/students_repository.dart';

class GetStudentProfileUseCase {
  const GetStudentProfileUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<StudentProfile>> call(int studentId) {
    return _repository.getStudentProfile(studentId);
  }
}
