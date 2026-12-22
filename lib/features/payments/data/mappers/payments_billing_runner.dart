import '../../../../core/database/app_database.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/bulk_batch_summary.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import '../datasources/payments_local_datasource.dart';
import 'family_billing_calculator.dart';
import 'family_month_shares.dart';
import 'payment_mapper.dart';
import 'payment_summary_builder.dart';

class PaymentsBillingRunner {
  const PaymentsBillingRunner(this._ds);

  final PaymentsLocalDataSource _ds;

  Future<int> generateMonthBilling(String monthYear) async {
    if (monthYear.compareTo(MonthYearHelper.current()) > 0) return 0;
    final activeStudents = await _ds.getActiveStudents();
    final existing = await _ds.getPaymentsForMonth(monthYear);
    final existingIds = existing.map((e) => e.studentId).toSet();
    final plans = {for (final p in await _ds.getAllPlans()) p.id: p};
    final families = {for (final f in await _ds.getAllFamilies()) f.id: f};
    final shares = computeMonthFamilyShares(
      activeStudents: activeStudents,
      monthYear: monthYear,
      plans: plans,
      families: families,
    );
    var created = 0;

    for (final student in activeStudents) {
      if (existingIds.contains(student.id)) continue;
      final joinMonth = MonthYearHelper.fromDate(student.createdAt);
      if (joinMonth.compareTo(monthYear) > 0) continue;
      if (FamilyBillingCalculator.hasMissingPlan(student, plans)) continue;
      final id = await _insertStudentBill(
        student,
        monthYear,
        plans,
        shares[student.id] ?? 0,
      );
      if (id > 0) created++;
    }
    return created;
  }

  Future<Result<MonthlyPayment>> generateStudentMonthBill({
    required int studentId,
    required String monthYear,
  }) async {
    final existing = await _ds.getPaymentByStudentAndMonth(
      studentId: studentId,
      monthYear: monthYear,
    );
    if (existing != null) {
      return const Err(ConflictFailure('توجد فاتورة مسجلة لهذا الشهر بالفعل'));
    }
    final student = await _ds.getStudentById(studentId);
    if (student == null) {
      return const Err(NotFoundFailure('الطالب غير موجود'));
    }
    final plans = {for (final p in await _ds.getAllPlans()) p.id: p};
    if (FamilyBillingCalculator.hasMissingPlan(student, plans)) {
      return const Err(
        ValidationFailure('يجب تعيين باقة للطالب قبل إنشاء فاتورة'),
      );
    }
    final familyShare = student.familyId == null
        ? 0.0
        : computeMonthFamilyShares(
                activeStudents: await _ds.getActiveStudents(),
                monthYear: monthYear,
                plans: plans,
                families: {for (final f in await _ds.getAllFamilies()) f.id: f},
              )[student.id] ??
              0.0;
    final id = await _insertStudentBill(student, monthYear, plans, familyShare);
    if (id <= 0) {
      return const Err(ConflictFailure('توجد فاتورة مسجلة لهذا الشهر بالفعل'));
    }
    final created = await _ds.getPaymentByStudentAndMonth(
      studentId: studentId,
      monthYear: monthYear,
    );
    return created == null
        ? const Err(DatabaseFailure('تعذر إنشاء فاتورة الشهر'))
        : Success(PaymentMapper.toPaymentEntity(created));
  }

  Future<int> _insertStudentBill(
    StudentRow student,
    String monthYear,
    Map<int, PaymentPlanRow> plans,
    double familyDiscountShare,
  ) => _ds.insertPayment(
    PaymentMapper.toInsertCompanion(
      studentId: student.id,
      monthYear: monthYear,
      billing: FamilyBillingCalculator.calculateStudent(
        student: student,
        plans: plans,
        familyDiscountShare: familyDiscountShare,
      ),
    ),
  );

  Future<List<MonthlyPaymentRow>> getFamilyPayments({
    required int familyId,
    required String monthYear,
  }) async {
    final ids = (await _ds.getFamilyMembers(familyId))
        .map((m) => m.id)
        .toList();
    return _ds.getPaymentsForStudentsAndMonth(
      studentIds: ids,
      monthYear: monthYear,
    );
  }

  Future<List<MonthlyPaymentSummary>> buildSummaries(
    Future<List<MonthlyPaymentRow>> Function() load,
  ) async {
    final payments = await load();
    return PaymentSummaryBuilder.buildSummaries(
      payments: payments,
      students: await _ds.getAllStudents(),
      schedules: await _ds.getAllSchedules(),
      families: await _ds.getAllFamilies(),
      transactions: await _ds.getTransactionsForPayments(
        payments.map((p) => p.id).toList(),
      ),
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
