import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';

class PaymentPlansLocalDataSource {
  const PaymentPlansLocalDataSource(this._dao);

  final PaymentPlansDao _dao;

  Stream<void> watchPlansChanged() => _dao.watchPlansChanged();

  Future<List<PaymentPlanRow>> getAllPlans() => _dao.getAllPlans();

  Future<List<PaymentPlanRow>> getActivePlans() => _dao.getActivePlans();

  Future<PaymentPlanRow?> getPlanById(int id) => _dao.getPlanById(id);

  Future<int> insertPlan(PaymentPlansTableCompanion entry) =>
      _dao.insertPlan(entry);

  Future<bool> updatePlan(PaymentPlansTableCompanion entry) =>
      _dao.updatePlan(entry);

  Future<int> setPlanActive(int id, {required bool isActive}) =>
      _dao.setPlanActive(id, isActive: isActive);

  Future<int> deletePaymentPlan(int id) => _dao.deletePaymentPlan(id);
}
