import '../../../../core/errors/result.dart';
import '../entities/family_with_members.dart';
import '../repositories/families_repository.dart';

class GetFamilyByIdUseCase {
  const GetFamilyByIdUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<FamilyWithMembers>> call(int id) {
    return _repository.getFamilyById(id);
  }
}
