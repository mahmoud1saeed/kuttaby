import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student.dart';
import '../entities/student_enums.dart';
import '../repositories/students_repository.dart';

class UpdateStudentUseCase {
  const UpdateStudentUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<Student>> call(Student student) async {
    final trimmedName = student.name.trim();
    if (trimmedName.isEmpty) {
      return const Err(ValidationFailure('اسم الطالب مطلوب'));
    }
    if (student.feeType == FeeType.custom &&
        (student.customAmount == null || student.customAmount! < 0)) {
      return const Err(ValidationFailure('أدخل مبلغًا مخصصًا صحيحًا'));
    }

    return _repository.updateStudent(
      student.copyWith(
        name: trimmedName,
        phone: student.phone?.trim().isEmpty ?? true
            ? null
            : student.phone!.trim(),
        notes: student.notes?.trim().isEmpty ?? true
            ? null
            : student.notes!.trim(),
      ),
    );
  }
}
