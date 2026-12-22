import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../entities/family.dart';
import '../repositories/families_repository.dart';

class CreateFamilyUseCase {
  const CreateFamilyUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<Family>> call({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
  }) async {
    final name = parentName.trim();
    final phone = parentPhone.trim();
    if (name.isEmpty) {
      return const Err(ValidationFailure('اسم ولي الأمر مطلوب'));
    }
    if (phone.isEmpty) {
      return const Err(ValidationFailure('رقم هاتف ولي الأمر مطلوب'));
    }
    if (discountType != null && (discountValue == null || discountValue < 0)) {
      return const Err(ValidationFailure('أدخل قيمة خصم صحيحة'));
    }

    return _repository.createFamily(
      parentName: name,
      parentPhone: phone,
      alternativePhone: _nullIfEmpty(alternativePhone),
      relationship: _nullIfEmpty(relationship),
      discountType: discountType,
      discountValue: discountType == null ? null : discountValue,
      notes: _nullIfEmpty(notes),
    );
  }

  String? _nullIfEmpty(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
