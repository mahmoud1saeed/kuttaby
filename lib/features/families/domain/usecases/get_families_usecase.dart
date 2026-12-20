import '../../../../core/errors/result.dart';
import '../entities/family_with_members.dart';
import '../repositories/families_repository.dart';

class GetFamiliesUseCase {
  const GetFamiliesUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<List<FamilyWithMembers>>> call() {
    return _repository.getFamiliesWithMembers();
  }
}
