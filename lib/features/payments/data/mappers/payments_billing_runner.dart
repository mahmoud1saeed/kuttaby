import '../../../../core/database/app_database.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../../domain/entities/billing_calculator.dart';
import '../../domain/entities/bulk_batch_summary.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import '../datasources/payments_local_datasource.dart';
import 'payment_mapper.dart';
import 'payment_summary_builder.dart';

class PaymentsBillingRunner {
  const PaymentsBillingRunner(this._ds);

  final PaymentsLocalDataSource _ds;

  Future<int> generateMonthBilling(String monthYear) async {
    final activeStudents = await _ds.getActiveStudents();
    final existing = await _ds.getPaymentsForMonth(monthYear);
    final existingIds = existing.map((e) => e.studentId).toSet();
    final plans = {for (final p in await _ds.getAllPlans()) p.id: p};
    var created = 0;

    for (final student in activeStudents) {
      if (existingIds.contains(student.id)) continue;
      final billing = BillingCalculator.calculateInitial(
        feeType: FeeType.fromValue(student.feeType),
        planAmount: student.planId == null
            ? null
            : plans[student.planId!]?.defaultAmount,
        customAmount: student.customAmount,
        discountType: DiscountType.fromValue(student.discountType),
        discountValue: student.discountValue,
      );
      final insertedId = await _ds.insertPayment(
        PaymentMapper.toInsertCompanion(
          studentId: student.id,
          monthYear: monthYear,
          billing: billing,
        ),
      );
      if (insertedId > 0) created++;
    }
    return created;
  }

  Future<List<MonthlyPaymentRow>> getFamilyPayments({
    required int familyId,
    required String monthYear,
  }) async {
    final members = await _ds.getFamilyMembers(familyId);
    final ids = members.map((m) => m.id).toList();
    return _ds.getPaymentsForStudentsAndMonth(
      studentIds: ids,
      monthYear: monthYear,
    );
  }

  Future<List<MonthlyPaymentSummary>> buildSummaries(
    Future<List<MonthlyPaymentRow>> Function() load,
  ) async {
    final payments = await load();
    final ids = payments.map((p) => p.id).toList();
    return PaymentSummaryBuilder.buildSummaries(
      payments: payments,
      students: await _ds.getAllStudents(),
      schedules: await _ds.getAllSchedules(),
      families: await _ds.getAllFamilies(),
      transactions: await _ds.getTransactionsForPayments(ids),
    );
  }

  Future<List<BulkBatchSummary>> getFamilyBatches({
    required int familyId,
    required String monthYear,
  }) async {
    final bills = await getFamilyPayments(
      familyId: familyId,
      monthYear: monthYear,
    );
    final txns = await _ds.getTransactionsForPayments(
      bills.map((b) => b.id).toList(),
    );
    return PaymentSummaryBuilder.groupBatches(txns);
  }
}
