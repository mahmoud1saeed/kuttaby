import '../../../../core/errors/result.dart';
import '../repositories/families_repository.dart';

class DeleteFamilyUseCase {
  const DeleteFamilyUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<void>> call(int familyId) => _repository.deleteFamily(familyId);
}
