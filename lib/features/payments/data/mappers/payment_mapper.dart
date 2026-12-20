import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/billing_calculator.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import '../../domain/entities/payment_status.dart';
import '../../domain/entities/payment_transaction.dart';

abstract final class PaymentMapper {
  static MonthlyPayment toPaymentEntity(MonthlyPaymentRow row) =>
      MonthlyPayment(
        id: row.id,
        studentId: row.studentId,
        monthYear: row.monthYear,
        baseAmount: row.baseAmount,
        discountAmount: row.discountAmount,
        requiredAmount: row.requiredAmount,
        paidAmount: row.paidAmount,
        status: PaymentStatus.fromValue(row.status),
        notes: row.notes,
        createdAt: row.createdAt,
      );

  static PaymentTransaction toTransactionEntity(PaymentTransactionRow row) =>
      PaymentTransaction(
        id: row.id,
        monthlyPaymentId: row.monthlyPaymentId,
        batchId: row.batchId,
        amount: row.amount,
        paidAt: row.paidAt,
        notes: row.notes,
      );

  static MonthlyPaymentsTableCompanion toInsertCompanion({
    required int studentId,
    required String monthYear,
    required CalculatedBilling billing,
  }) => MonthlyPaymentsTableCompanion.insert(
    studentId: studentId,
    monthYear: monthYear,
    baseAmount: billing.baseAmount,
    discountAmount: Value(billing.discountAmount),
    requiredAmount: billing.requiredAmount,
    paidAmount: const Value(0),
    status: Value(billing.initialStatus.value),
  );

  static MonthlyPaymentSummary toSummary({
    required MonthlyPaymentRow paymentRow,
    required StudentRow studentRow,
    required String scheduleName,
    String? parentPhone,
    List<PaymentTransactionRow> transactions = const [],
  }) => MonthlyPaymentSummary(
    payment: toPaymentEntity(paymentRow),
    studentName: studentRow.name,
    scheduleId: studentRow.scheduleId,
    scheduleName: scheduleName,
    familyId: studentRow.familyId,
    parentPhone: parentPhone ?? studentRow.phone,
    isPermanentExempt: studentRow.feeType == 'exempt',
    transactions: transactions.map(toTransactionEntity).toList(),
  );
}
