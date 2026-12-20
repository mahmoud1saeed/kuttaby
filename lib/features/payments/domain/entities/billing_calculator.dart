import '../../../students/domain/entities/student_enums.dart';
import 'bulk_payment_allocation.dart';
import 'monthly_payment_summary.dart';
import 'payment_status.dart';

class CalculatedBilling {
  const CalculatedBilling({
    required this.baseAmount,
    required this.discountAmount,
    required this.requiredAmount,
    required this.initialStatus,
  });

  final double baseAmount;
  final double discountAmount;
  final double requiredAmount;
  final PaymentStatus initialStatus;
}

abstract final class BillingCalculator {
  static double roundMoney(double value) {
    return (value * 100).roundToDouble() / 100;
  }

  static CalculatedBilling calculateInitial({
    required FeeType feeType,
    double? planAmount,
    double? customAmount,
    DiscountType? discountType,
    double? discountValue,
  }) {
    if (feeType == FeeType.exempt) {
      return const CalculatedBilling(
        baseAmount: 0,
        discountAmount: 0,
        requiredAmount: 0,
        initialStatus: PaymentStatus.exempt,
      );
    }

    final rawBase = feeType == FeeType.custom
        ? (customAmount ?? 0)
        : (planAmount ?? 0);
    final baseAmount = roundMoney(rawBase < 0 ? 0 : rawBase);

    double rawDiscount = 0;
    if (discountType != null && (discountValue ?? 0) > 0) {
      rawDiscount = switch (discountType) {
        DiscountType.fixed => discountValue!,
        DiscountType.percent => baseAmount * (discountValue! / 100),
      };
    }
    final discountAmount = roundMoney(rawDiscount.clamp(0, baseAmount));
    final requiredAmount = roundMoney(
      (baseAmount - discountAmount).clamp(0, baseAmount),
    );
    final initialStatus = requiredAmount <= 0
        ? PaymentStatus.full
        : PaymentStatus.unpaid;

    return CalculatedBilling(
      baseAmount: baseAmount,
      discountAmount: discountAmount,
      requiredAmount: requiredAmount,
      initialStatus: initialStatus,
    );
  }

  static PaymentStatus computeStatus({
    required double requiredAmount,
    required double paidAmount,
    required bool isExempt,
  }) {
    if (isExempt && paidAmount <= 0) return PaymentStatus.exempt;
    if (requiredAmount <= 0 || paidAmount + 0.001 >= requiredAmount) {
      return PaymentStatus.full;
    }
    if (paidAmount > 0) return PaymentStatus.partial;
    return PaymentStatus.unpaid;
  }

  static List<BulkPaymentAllocation> distributeBulkAmount({
    required List<MonthlyPaymentSummary> bills,
    required double lumpSum,
  }) {
    var left = roundMoney(lumpSum < 0 ? 0 : lumpSum);
    final result = <BulkPaymentAllocation>[];
    for (final bill in bills) {
      final remaining = bill.payment.remainingAmount;
      if (remaining <= 0) continue;
      final allocated = roundMoney(left >= remaining ? remaining : left);
      left = roundMoney((left - allocated).clamp(0, double.infinity));
      result.add(
        BulkPaymentAllocation(
          monthlyPaymentId: bill.payment.id,
          studentId: bill.payment.studentId,
          studentName: bill.studentName,
          remainingBefore: remaining,
          amount: allocated,
        ),
      );
    }
    return result;
  }
}
