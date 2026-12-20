import '../../../../core/errors/result.dart';
import '../repositories/families_repository.dart';

class AssignStudentToFamilyUseCase {
  const AssignStudentToFamilyUseCase(this._repository);

  final FamiliesRepository _repository;

  Future<Result<void>> call({required int studentId, required int? familyId}) {
    return _repository.assignStudentToFamily(
      studentId: studentId,
      familyId: familyId,
    );
  }
}
