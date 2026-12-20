import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/features/payments/domain/entities/billing_calculator.dart';
import 'package:kuttaby/features/payments/domain/entities/monthly_payment.dart';
import 'package:kuttaby/features/payments/domain/entities/monthly_payment_summary.dart';
import 'package:kuttaby/features/payments/domain/entities/payment_status.dart';
import 'package:kuttaby/features/students/domain/entities/student_enums.dart';

void main() {
  test('calculates fixed and percent discounts transparently', () {
    final fixed = BillingCalculator.calculateInitial(
      feeType: FeeType.plan,
      planAmount: 200,
      discountType: DiscountType.fixed,
      discountValue: 50,
    );
    expect(fixed.baseAmount, 200);
    expect(fixed.discountAmount, 50);
    expect(fixed.requiredAmount, 150);
    expect(fixed.initialStatus, PaymentStatus.unpaid);

    final percent = BillingCalculator.calculateInitial(
      feeType: FeeType.custom,
      customAmount: 300,
      discountType: DiscountType.percent,
      discountValue: 25,
    );
    expect(percent.baseAmount, 300);
    expect(percent.discountAmount, 75);
    expect(percent.requiredAmount, 225);
  });

  test('permanent exempt yields zero required and exempt status', () {
    final res = BillingCalculator.calculateInitial(
      feeType: FeeType.exempt,
      planAmount: 200,
      discountType: DiscountType.fixed,
      discountValue: 50,
    );
    expect(res.baseAmount, 0);
    expect(res.discountAmount, 0);
    expect(res.requiredAmount, 0);
    expect(res.initialStatus, PaymentStatus.exempt);
  });

  test('computeStatus covers unpaid, partial, full, and exempt', () {
    expect(
      BillingCalculator.computeStatus(
        requiredAmount: 100,
        paidAmount: 0,
        isExempt: false,
      ),
      PaymentStatus.unpaid,
    );
    expect(
      BillingCalculator.computeStatus(
        requiredAmount: 100,
        paidAmount: 40,
        isExempt: false,
      ),
      PaymentStatus.partial,
    );
    expect(
      BillingCalculator.computeStatus(
        requiredAmount: 100,
        paidAmount: 100,
        isExempt: false,
      ),
      PaymentStatus.full,
    );
    expect(
      BillingCalculator.computeStatus(
        requiredAmount: 100,
        paidAmount: 0,
        isExempt: true,
      ),
      PaymentStatus.exempt,
    );
  });

  test(
    'distributeBulkAmount allocates lump sum sequentially across siblings',
    () {
      MonthlyPaymentSummary makeBill(
        int id,
        String name,
        double req,
        double paid,
      ) {
        return MonthlyPaymentSummary(
          payment: MonthlyPayment(
            id: id,
            studentId: id,
            monthYear: '2026-12',
            baseAmount: req,
            discountAmount: 0,
            requiredAmount: req,
            paidAmount: paid,
            status: paid > 0 ? PaymentStatus.partial : PaymentStatus.unpaid,
            createdAt: DateTime(2026, 12, 1),
          ),
          studentName: name,
          scheduleId: 1,
          scheduleName: 'صباحي',
          isPermanentExempt: false,
        );
      }

      final result = BillingCalculator.distributeBulkAmount(
        bills: [makeBill(1, 'أحمد', 200, 0), makeBill(2, 'مريم', 150, 50)],
        lumpSum: 260,
      );
      expect(result.length, 2);
      expect(result[0].amount, 200);
      expect(result[1].amount, 60);
    },
  );
}
