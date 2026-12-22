import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/monthly_payments_dao.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';
import '../../../../core/database/daos/students_dao.dart';
import '../../../payments/data/mappers/family_billing_calculator.dart';

class FamiliesLocalDataSource {
  const FamiliesLocalDataSource(
    this._dao, [
    this._studentsDao,
    this._paymentsDao,
    this._plansDao,
  ]);

  final FamiliesDao _dao;
  final StudentsDao? _studentsDao;
  final MonthlyPaymentsDao? _paymentsDao;
  final PaymentPlansDao? _plansDao;

  Future<List<FamilyRow>> getAllFamilies() => _dao.getAllFamilies();

  Future<FamilyRow?> getFamilyById(int id) => _dao.getFamilyById(id);

  Future<int> insertFamily(FamiliesTableCompanion entry) {
    return _dao.insertFamily(entry);
  }

  Future<bool> updateFamily(FamiliesTableCompanion entry) {
    return _dao.updateFamily(entry);
  }

  Future<bool> updateFamilyAndSyncCurrentBills(
    int familyId,
    FamiliesTableCompanion entry,
  ) async {
    final ok = await _dao.updateFamily(entry);
    final studentsDao = _studentsDao;
    final paymentsDao = _paymentsDao;
    final plansDao = _plansDao;
    if (ok && studentsDao != null && paymentsDao != null && plansDao != null) {
      await FamilyBillingCalculator.syncFamilyCurrentMonth(
        familyId: familyId,
        familiesDao: _dao,
        studentsDao: studentsDao,
        paymentsDao: paymentsDao,
        plansDao: plansDao,
      );
    }
    return ok;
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
