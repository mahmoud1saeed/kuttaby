import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/monthly_payments_table.dart';
import '../tables/payment_transactions_table.dart';

part 'monthly_payments_dao.g.dart';

@DriftAccessor(tables: [MonthlyPaymentsTable, PaymentTransactionsTable])
class MonthlyPaymentsDao extends DatabaseAccessor<AppDatabase>
    with _$MonthlyPaymentsDaoMixin {
  MonthlyPaymentsDao(super.db);

  Future<List<MonthlyPaymentRow>> getPaymentsForMonth(String monthYear) {
    return (select(
      monthlyPaymentsTable,
    )..where((t) => t.monthYear.equals(monthYear))).get();
  }

  Future<List<MonthlyPaymentRow>> getPaymentsForStudentsAndMonth({
    required List<int> studentIds,
    required String monthYear,
  }) {
    if (studentIds.isEmpty) return Future.value(const []);
    return (select(monthlyPaymentsTable)..where(
          (t) => t.monthYear.equals(monthYear) & t.studentId.isIn(studentIds),
        ))
        .get();
  }

  Future<List<MonthlyPaymentRow>> getPaymentsForStudent(int studentId) {
    return (select(monthlyPaymentsTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([(t) => OrderingTerm.desc(t.monthYear)]))
        .get();
  }

  Future<MonthlyPaymentRow?> getPaymentById(int id) {
    return (select(
      monthlyPaymentsTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<MonthlyPaymentRow?> getPaymentByStudentAndMonth({
    required int studentId,
    required String monthYear,
  }) {
    return (select(monthlyPaymentsTable)..where(
          (t) => t.studentId.equals(studentId) & t.monthYear.equals(monthYear),
        ))
        .getSingleOrNull();
  }

  Future<int> insertPayment(MonthlyPaymentsTableCompanion entry) {
    return into(monthlyPaymentsTable)
        .insert(entry, mode: InsertMode.insertOrIgnore);
  }

  Future<int> updatePaymentState({
    required int id,
    required double paidAmount,
    required String status,
    String? notes,
  }) {
    return (update(monthlyPaymentsTable)..where((t) => t.id.equals(id))).write(
      MonthlyPaymentsTableCompanion(
        paidAmount: Value(paidAmount),
        status: Value(status),
        notes: notes == null ? const Value.absent() : Value(notes),
      ),
    );
  }

  Future<int> updatePaymentBilling({
    required int id,
    required double baseAmount,
    required double discountAmount,
    required double requiredAmount,
    required String status,
  }) {
    return (update(monthlyPaymentsTable)..where((t) => t.id.equals(id))).write(
      MonthlyPaymentsTableCompanion(
        baseAmount: Value(baseAmount),
        discountAmount: Value(discountAmount),
        requiredAmount: Value(requiredAmount),
        status: Value(status),
      ),
    );
  }

  Future<MonthlyPaymentRow> recomputePaymentFromTransactions(
    int monthlyPaymentId,
  ) async {
    final payment = await getPaymentById(monthlyPaymentId);
    if (payment == null) {
      throw StateError('MonthlyPayment $monthlyPaymentId not found');
    }
    final txns = await (select(
      paymentTransactionsTable,
    )..where((t) => t.monthlyPaymentId.equals(monthlyPaymentId))).get();
    final rawSum = txns.fold<double>(0, (acc, row) => acc + row.amount);
    final paidAmount = (rawSum * 100).roundToDouble() / 100;
    final nextStatus = _resolveStatus(
      requiredAmount: payment.requiredAmount,
      paidAmount: paidAmount,
      isExempt: payment.status == 'exempt',
    );
    await updatePaymentState(
      id: monthlyPaymentId,
      paidAmount: paidAmount,
      status: nextStatus,
    );
    return (await getPaymentById(monthlyPaymentId))!;
  }

  String _resolveStatus({
    required double requiredAmount,
    required double paidAmount,
    required bool isExempt,
  }) {
    if (isExempt && paidAmount <= 0) return 'exempt';
    if (requiredAmount > 0 && paidAmount + 0.001 >= requiredAmount) {
      return 'full';
    }
    if (paidAmount > 0) return 'partial';
    return 'unpaid';
  }
}
