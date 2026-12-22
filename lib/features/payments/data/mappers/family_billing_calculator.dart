import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/monthly_payments_dao.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';
import '../../../../core/database/daos/students_dao.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../students/domain/entities/student_enums.dart';
import '../../domain/entities/billing_calculator.dart';
import '../../domain/entities/payment_status.dart';

abstract final class FamilyBillingCalculator {
  static bool hasMissingPlan(StudentRow s, Map<int, PaymentPlanRow> plans) =>
      FeeType.fromValue(s.feeType) == FeeType.plan &&
      (s.planId == null || !plans.containsKey(s.planId));

  static double baseAmountOf(StudentRow s, Map<int, PaymentPlanRow> plans) {
    final feeType = FeeType.fromValue(s.feeType);
    if (feeType == FeeType.exempt) return 0.0;
    final raw = feeType == FeeType.custom
        ? (s.customAmount ?? 0.0)
        : (s.planId == null ? 0.0 : (plans[s.planId!]?.defaultAmount ?? 0.0));
    return BillingCalculator.roundMoney(raw < 0.0 ? 0.0 : raw);
  }

  static Map<int, double> computeFamilyShares({
    required FamilyRow? family,
    required List<StudentRow> activeBilledSiblings,
    required Map<int, PaymentPlanRow> plans,
  }) {
    final discountType = DiscountType.fromValue(family?.discountType);
    final discountValue = family?.discountValue ?? 0;
    if (family == null || discountType == null || discountValue <= 0) {
      return const {};
    }
    if (activeBilledSiblings.isEmpty) return const {};

    if (discountType == DiscountType.percent) {
      return {
        for (final s in activeBilledSiblings)
          s.id: BillingCalculator.roundMoney(
            baseAmountOf(s, plans) * (discountValue / 100),
          ),
      };
    }

    final capacities = activeBilledSiblings.map((s) {
      final base = baseAmountOf(s, plans);
      final indiv = BillingCalculator.studentDiscountAmount(
        baseAmount: base,
        discountType: DiscountType.fromValue(s.discountType),
        discountValue: s.discountValue,
      );
      return (studentId: s.id, capacity: base - indiv);
    }).toList();
    return BillingCalculator.distributeFixedDiscount(
      siblings: capacities,
      totalDiscount: discountValue,
    );
  }

  static CalculatedBilling calculateStudent({
    required StudentRow student,
    required Map<int, PaymentPlanRow> plans,
    double familyDiscountShare = 0,
  }) => BillingCalculator.calculateInitial(
    feeType: FeeType.fromValue(student.feeType),
    planAmount: student.planId == null
        ? null
        : plans[student.planId!]?.defaultAmount,
    customAmount: student.customAmount,
    discountType: DiscountType.fromValue(student.discountType),
    discountValue: student.discountValue,
    familyDiscountShare: familyDiscountShare,
  );

  static Future<void> syncFamilyCurrentMonth({
    required int familyId,
    required FamiliesDao familiesDao,
    required StudentsDao studentsDao,
    required MonthlyPaymentsDao paymentsDao,
    required PaymentPlansDao plansDao,
  }) async {
    final currentMonth = MonthYearHelper.current();
    final family = await familiesDao.getFamilyById(familyId);
    final plans = {for (final p in await plansDao.getAllPlans()) p.id: p};
    final active = await studentsDao.getStudents(isActive: true);
    final members = active
        .where(
          (s) =>
              s.familyId == familyId &&
              MonthYearHelper.fromDate(s.createdAt).compareTo(currentMonth) <=
                  0,
        )
        .toList();
    final billed = members
        .where(
          (s) =>
              FeeType.fromValue(s.feeType) != FeeType.exempt &&
              !hasMissingPlan(s, plans),
        )
        .toList();
    final shares = computeFamilyShares(
      family: family,
      activeBilledSiblings: billed,
      plans: plans,
    );
    for (final s in members) {
      if (hasMissingPlan(s, plans)) continue;
      final existing = await paymentsDao.getPaymentByStudentAndMonth(
        studentId: s.id,
        monthYear: currentMonth,
      );
      if (existing == null || existing.paidAmount > 0) continue;
      final billing = calculateStudent(
        student: s,
        plans: plans,
        familyDiscountShare: shares[s.id] ?? 0,
      );
      final keepSingleExempt =
          existing.status == PaymentStatus.exempt.value &&
          FeeType.fromValue(s.feeType) != FeeType.exempt;
      await paymentsDao.updatePaymentBilling(
        id: existing.id,
        baseAmount: billing.baseAmount,
        discountAmount: billing.discountAmount,
        requiredAmount: billing.requiredAmount,
        status: keepSingleExempt
            ? PaymentStatus.exempt.value
            : billing.initialStatus.value,
      );
    }
  }
}
