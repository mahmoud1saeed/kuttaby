import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/payment_plans_table.dart';

part 'payment_plans_dao.g.dart';

@DriftAccessor(tables: [PaymentPlansTable])
class PaymentPlansDao extends DatabaseAccessor<AppDatabase>
    with _$PaymentPlansDaoMixin {
  PaymentPlansDao(super.db);

  Stream<void> watchPlansChanged() {
    return db
        .tableUpdates(TableUpdateQuery.onTable(paymentPlansTable))
        .map((_) {});
  }

  Future<List<PaymentPlanRow>> getAllPlans() {
    return (select(paymentPlansTable)..orderBy([
          (t) => OrderingTerm.desc(t.isActive),
          (t) => OrderingTerm.asc(t.name),
        ]))
        .get();
  }

  Future<List<PaymentPlanRow>> getActivePlans() {
    return (select(paymentPlansTable)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<PaymentPlanRow?> getPlanById(int id) {
    return (select(
      paymentPlansTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertPlan(PaymentPlansTableCompanion entry) {
    return into(paymentPlansTable).insert(entry);
  }

  Future<bool> updatePlan(PaymentPlansTableCompanion entry) {
    return update(paymentPlansTable).replace(entry);
  }

  Future<int> setPlanActive(int id, {required bool isActive}) {
    return (update(paymentPlansTable)..where((t) => t.id.equals(id))).write(
      PaymentPlansTableCompanion(isActive: Value(isActive)),
    );
  }

  Future<int> deletePaymentPlan(int planId) {
    return db.transaction(() async {
      await (db.update(db.studentsTable)..where((t) => t.planId.equals(planId)))
          .write(const StudentsTableCompanion(planId: Value(null)));
      return (db.delete(
        paymentPlansTable,
      )..where((t) => t.id.equals(planId))).go();
    });
  }
}
