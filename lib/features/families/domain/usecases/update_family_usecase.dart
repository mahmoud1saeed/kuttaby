import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/family.dart';
import '../repositories/families_repository.dart';

class UpdateFamilyUseCase {
  const UpdateFamilyUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<Family>> call(Family family) async {
    if (family.parentName.trim().isEmpty) {
      return const Err(ValidationFailure('اسم ولي الأمر مطلوب'));
    }
    if (family.parentPhone.trim().isEmpty) {
      return const Err(ValidationFailure('رقم هاتف ولي الأمر مطلوب'));
    }
    if (family.discountType != null &&
        (family.discountValue == null || family.discountValue! < 0)) {
      return const Err(ValidationFailure('أدخل قيمة خصم صحيحة'));
    }

    return _repository.updateFamily(
      family.copyWith(
        parentName: family.parentName.trim(),
        parentPhone: family.parentPhone.trim(),
        alternativePhone: _nullIfEmpty(family.alternativePhone),
        relationship: _nullIfEmpty(family.relationship),
        clearDiscount: family.discountType == null,
        notes: _nullIfEmpty(family.notes),
      ),
    );
  }

  String? _nullIfEmpty(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
