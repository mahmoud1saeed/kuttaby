import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/monthly_payments_dao.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';
import '../../../../core/database/daos/students_dao.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../payments/data/mappers/family_billing_calculator.dart';
import '../../../payments/data/mappers/payment_mapper.dart';
import '../../../payments/domain/entities/billing_calculator.dart';
import '../../../payments/domain/entities/payment_status.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';

abstract final class StudentBillingSync {
  static bool feeFieldsChanged(StudentRow prev, Student next) =>
      prev.feeType != next.feeType.value ||
      prev.planId != next.planId ||
      prev.familyId != next.familyId ||
      prev.customAmount != next.customAmount ||
      prev.discountType != next.discountType?.value ||
      prev.discountValue != next.discountValue;

  static bool isStrayZeroFull(MonthlyPaymentRow row) =>
      row.requiredAmount == 0 &&
      row.paidAmount == 0 &&
      row.status == PaymentStatus.full.value;

  static Future<void> syncCurrentMonth({
    required StudentRow previous,
    required Student updated,
    required MonthlyPaymentsDao paymentsDao,
    required PaymentPlansDao plansDao,
    FamiliesDao? familiesDao,
    StudentsDao? studentsDao,
  }) async {
    final currentMonth = MonthYearHelper.current();
    final existing = await paymentsDao.getPaymentByStudentAndMonth(
      studentId: updated.id,
      monthYear: currentMonth,
    );
    final changed = feeFieldsChanged(previous, updated);
    if (existing != null &&
        (existing.paidAmount > 0 || (!changed && !isStrayZeroFull(existing)))) {
      return;
    }
    if (existing == null && (!updated.isActive || !changed)) return;
    if (existing == null &&
        MonthYearHelper.fromDate(updated.createdAt).compareTo(currentMonth) >
            0) {
      return;
    }

    double? planAmount;
    if (updated.feeType == FeeType.plan) {
      if (updated.planId == null) return;
      final plan = await plansDao.getPlanById(updated.planId!);
      if (plan == null) return;
      planAmount = plan.defaultAmount;
    }

    final billing = BillingCalculator.calculateInitial(
      feeType: updated.feeType,
      planAmount: planAmount,
      customAmount: updated.customAmount,
      discountType: updated.discountType,
      discountValue: updated.discountValue,
    );

    if (existing == null) {
      await paymentsDao.insertPayment(
        PaymentMapper.toInsertCompanion(
          studentId: updated.id,
          monthYear: currentMonth,
          billing: billing,
        ),
      );
    } else {
      await paymentsDao.updatePaymentBilling(
        id: existing.id,
        baseAmount: billing.baseAmount,
        discountAmount: billing.discountAmount,
        requiredAmount: billing.requiredAmount,
        status: billing.initialStatus.value,
      );
    }

    if (familiesDao == null || studentsDao == null) return;
    final familyIds = <int>{
      if (previous.familyId != null) previous.familyId!,
      if (updated.familyId != null) updated.familyId!,
    };
    for (final fId in familyIds) {
      await FamilyBillingCalculator.syncFamilyCurrentMonth(
        familyId: fId,
        familiesDao: familiesDao,
        studentsDao: studentsDao,
        paymentsDao: paymentsDao,
        plansDao: plansDao,
      );
    }
  }
}
