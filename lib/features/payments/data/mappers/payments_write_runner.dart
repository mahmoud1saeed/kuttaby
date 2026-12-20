import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/billing_calculator.dart';
import '../../domain/entities/bulk_payment_allocation.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/payment_status.dart';
import '../datasources/payments_local_datasource.dart';
import 'payment_mapper.dart';

class PaymentsWriteRunner {
  const PaymentsWriteRunner(this._ds);

  final PaymentsLocalDataSource _ds;

  Future<Result<MonthlyPayment>> setMonthlyExemption({
    required int monthlyPaymentId,
    required bool exempt,
    String? notes,
  }) async {
    try {
      final existing = await _ds.getPaymentById(monthlyPaymentId);
      if (existing == null) {
        return const Err(NotFoundFailure('الفاتورة غير موجودة'));
      }
      if (exempt && existing.paidAmount > 0) {
        return const Err(
          ValidationFailure('لا يمكن إعفاء شهر مسدد جزئيًا أو كليًا'),
        );
      }
      final next = exempt
          ? PaymentStatus.exempt
          : BillingCalculator.computeStatus(
              requiredAmount: existing.requiredAmount,
              paidAmount: existing.paidAmount,
              isExempt: false,
            );
      await _ds.updatePaymentState(
        id: monthlyPaymentId,
        paidAmount: existing.paidAmount,
        status: next.value,
        notes: notes,
      );
      final updated = await _ds.getPaymentById(monthlyPaymentId);
      return Success(PaymentMapper.toPaymentEntity(updated!));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث حالة الإعفاء الشهري'));
    }
  }

  Future<Result<String>> commitBulkPayment({
    required String batchId,
    required List<BulkPaymentAllocation> allocations,
    DateTime? paidAt,
    String? notes,
  }) async {
    try {
      await _ds.commitBulkPayment(
        batchId: batchId,
        entries: allocations
            .map(
              (a) => (monthlyPaymentId: a.monthlyPaymentId, amount: a.amount),
            )
            .toList(),
        paidAt: paidAt ?? DateTime.now(),
        notes: notes,
      );
      return Success(batchId);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تسجيل الدفع العائلي المجمع'));
    }
  }

  Future<Result<void>> deleteTransaction(int transactionId) async {
    try {
      return await _ds.deleteTransactionAndRecompute(transactionId) == 0
          ? const Err(NotFoundFailure('الدفعة غير موجودة'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف الدفعة'));
    }
  }

  Future<Result<int>> undoBulkPayment(String batchId) async {
    try {
      final deleted = await _ds.undoBatchPayment(batchId);
      return deleted == 0
          ? const Err(NotFoundFailure('الدفعة المجمعة غير موجودة'))
          : Success(deleted);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر التراجع عن الدفعة المجمعة'));
    }
  }
}
