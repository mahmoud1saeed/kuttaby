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
    double familyDiscountShare = 0,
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
    final rawDiscount = studentDiscountAmount(
      baseAmount: baseAmount,
      discountType: discountType,
      discountValue: discountValue,
    );
    final familyShare = familyDiscountShare > 0 ? familyDiscountShare : 0.0;
    final discountAmount = roundMoney(
      (rawDiscount + familyShare).clamp(0, baseAmount),
    );
    final requiredAmount = roundMoney(
      (baseAmount - discountAmount).clamp(0, baseAmount),
    );
    return CalculatedBilling(
      baseAmount: baseAmount,
      discountAmount: discountAmount,
      requiredAmount: requiredAmount,
      initialStatus: PaymentStatus.unpaid,
    );
  }

  static double studentDiscountAmount({
    required double baseAmount,
    DiscountType? discountType,
    double? discountValue,
  }) {
    if (discountType == null || (discountValue ?? 0) <= 0) return 0;
    final raw = switch (discountType) {
      DiscountType.fixed => discountValue!,
      DiscountType.percent => baseAmount * (discountValue! / 100),
    };
    return roundMoney(raw.clamp(0, baseAmount));
  }

  static Map<int, double> distributeFixedDiscount({
    required List<({int studentId, double capacity})> siblings,
    required double totalDiscount,
  }) {
    final result = {for (final s in siblings) s.studentId: 0.0};
    var remainingCents =
        (roundMoney(totalDiscount < 0 ? 0 : totalDiscount) * 100).round();
    final caps = {
      for (final s in siblings)
        s.studentId: (roundMoney(s.capacity < 0 ? 0 : s.capacity) * 100)
            .round(),
    };
    final orderedIds = siblings.map((s) => s.studentId).toList()..sort();
    while (remainingCents > 0) {
      final eligible = orderedIds.where((id) => caps[id]! > 0).toList();
      if (eligible.isEmpty) break;
      final share = remainingCents ~/ eligible.length;
      final rem = remainingCents % eligible.length;
      var distributed = 0;
      for (var i = 0; i < eligible.length; i++) {
        final id = eligible[i];
        final want = share + (i < rem ? 1 : 0);
        if (want <= 0) continue;
        final give = want < caps[id]! ? want : caps[id]!;
        result[id] = roundMoney(result[id]! + give / 100);
        caps[id] = caps[id]! - give;
        distributed += give;
      }
      if (distributed == 0) break;
      remainingCents -= distributed;
    }
    return result;
  }

  static PaymentStatus computeStatus({
    required double requiredAmount,
    required double paidAmount,
    required bool isExempt,
  }) {
    if (isExempt && paidAmount <= 0) return PaymentStatus.exempt;
    if (requiredAmount > 0 && paidAmount + 0.001 >= requiredAmount) {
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
