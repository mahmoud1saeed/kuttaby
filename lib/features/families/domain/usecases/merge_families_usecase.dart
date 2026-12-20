import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../repositories/families_repository.dart';

class MergeFamiliesUseCase {
  const MergeFamiliesUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<void>> call({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) async {
    if (sourceFamilyId == targetFamilyId) {
      return const Err(ValidationFailure('لا يمكن دمج العائلة مع نفسها'));
    }
    return _repository.mergeFamilies(
      sourceFamilyId: sourceFamilyId,
      targetFamilyId: targetFamilyId,
    );
  }
}
