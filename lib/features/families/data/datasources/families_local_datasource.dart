import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';

class FamiliesLocalDataSource {
  const FamiliesLocalDataSource(this._dao);

  final FamiliesDao _dao;

  Future<List<FamilyRow>> getAllFamilies() => _dao.getAllFamilies();

  Future<FamilyRow?> getFamilyById(int id) => _dao.getFamilyById(id);

  Future<int> insertFamily(FamiliesTableCompanion entry) {
    return _dao.insertFamily(entry);
  }

  Future<bool> updateFamily(FamiliesTableCompanion entry) {
    return _dao.updateFamily(entry);
  }

  Future<List<TypedResult>> getMembersWithSchedule(int familyId) {
    return _dao.getMembersWithSchedule(familyId);
  }

  Future<List<TypedResult>> getAllMembersWithSchedule() {
    return _dao.getAllMembersWithSchedule();
  }

  Future<int> assignStudentToFamily({
    required int studentId,
    required int? familyId,
  }) {
    return _dao.assignStudentToFamily(studentId: studentId, familyId: familyId);
  }

  Stream<void> watchFamiliesChanged() => _dao.watchFamiliesChanged();

  Future<bool> deleteFamily(int familyId) => _dao.deleteFamily(familyId);

  Future<void> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) {
    return _dao.mergeFamilies(
      sourceFamilyId: sourceFamilyId,
      targetFamilyId: targetFamilyId,
    );
  }
}
