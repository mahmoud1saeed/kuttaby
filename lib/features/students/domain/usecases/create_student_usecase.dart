import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student.dart';
import '../entities/student_enums.dart';
import '../repositories/students_repository.dart';

class CreateStudentUseCase {
  const CreateStudentUseCase(this._repository);

  final StudentsRepository _repository;

  Future<Result<Student>> call({
    required String name,
    int? scheduleId,
    DateTime? birthDate,
    String? phone,
    int? planId,
    int? familyId,
    FeeType feeType = FeeType.plan,
    double? customAmount,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
    DateTime? createdAt,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const Err(ValidationFailure('اسم الطالب مطلوب'));
    }
    if (feeType == FeeType.custom &&
        (customAmount == null || customAmount < 0)) {
      return const Err(ValidationFailure('أدخل مبلغًا مخصصًا صحيحًا'));
    }

    return _repository.createStudent(
      name: trimmedName,
      scheduleId: scheduleId,
      birthDate: birthDate,
      phone: _nullIfEmpty(phone),
      planId: planId,
      familyId: familyId,
      feeType: feeType,
      customAmount: feeType == FeeType.custom ? customAmount : null,
      discountType: discountType,
      discountValue: discountValue,
      notes: _nullIfEmpty(notes),
      createdAt: createdAt,
    );
  }

  String? _nullIfEmpty(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
