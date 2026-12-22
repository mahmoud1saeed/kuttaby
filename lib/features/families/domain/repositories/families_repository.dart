import '../../../../core/errors/result.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../entities/family.dart';
import '../entities/family_with_members.dart';

abstract class FamiliesRepository {
  Future<Result<List<FamilyWithMembers>>> getFamiliesWithMembers();

  Future<Result<FamilyWithMembers>> getFamilyById(int id);

  Future<Result<Family>> createFamily({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
  });

  Future<Result<Family>> updateFamily(Family family);

  Future<Result<void>> assignStudentToFamily({
    required int studentId,
    required int? familyId,
  });

  Stream<void> watchFamiliesChanged();

  Future<Result<void>> deleteFamily(int familyId);

  Future<Result<void>> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  });
}
