import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/bulk_batch_summary.dart';
import '../../domain/entities/bulk_payment_allocation.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import '../../domain/entities/payment_transaction.dart';
import '../../domain/repositories/payments_repository.dart';
import '../datasources/payments_local_datasource.dart';
import '../mappers/payment_mapper.dart';
import '../mappers/payments_billing_runner.dart';
import '../mappers/payments_write_runner.dart';

class PaymentsRepositoryImpl implements PaymentsRepository {
  PaymentsRepositoryImpl(this._ds)
    : _billing = PaymentsBillingRunner(_ds),
      _writes = PaymentsWriteRunner(_ds);

  final PaymentsLocalDataSource _ds;
  final PaymentsBillingRunner _billing;
  final PaymentsWriteRunner _writes;

  @override
  Future<Result<int>> generateMonthBilling(String monthYear) => _guard(
    () => _billing.generateMonthBilling(monthYear),
    'تعذر توليد فواتير الشهر',
  );

  @override
  Future<Result<List<MonthlyPaymentSummary>>> getMonthPayments(
    String monthYear,
  ) => _guard(
    () => _billing.buildSummaries(() => _ds.getPaymentsForMonth(monthYear)),
    'تعذر تحميل بيانات الاشتراكات',
  );

  @override
  Future<Result<List<MonthlyPaymentSummary>>> getFamilyMonthPayments({
    required int familyId,
    required String monthYear,
  }) => _guard(
    () => _billing.buildSummaries(
      () =>
          _billing.getFamilyPayments(familyId: familyId, monthYear: monthYear),
    ),
    'تعذر تحميل بيانات الاشتراكات',
  );

  @override
  Future<Result<List<MonthlyPayment>>> getStudentPayments(int studentId) =>
      _guard(() async {
        final rows = await _ds.getPaymentsForStudent(studentId);
        return rows.map(PaymentMapper.toPaymentEntity).toList();
      }, 'تعذر تحميل سجل مدفوعات الطالب');

  @override
  Future<Result<List<PaymentTransaction>>> getTransactionsForPayment(
    int monthlyPaymentId,
  ) => _guard(() async {
    final rows = await _ds.getTransactionsForPayment(monthlyPaymentId);
    return rows.map(PaymentMapper.toTransactionEntity).toList();
  }, 'تعذر تحميل تفاصيل الدفعات');

  @override
  Future<Result<List<BulkBatchSummary>>> getFamilyBatchesForMonth({
    required int familyId,
    required String monthYear,
  }) => _guard(
    () => _billing.getFamilyBatches(familyId: familyId, monthYear: monthYear),
    'تعذر تحميل الدفعات المجمعة للعائلة',
  );

  @override
  Future<Result<PaymentTransaction>> recordPayment({
    required int monthlyPaymentId,
    required double amount,
    DateTime? paidAt,
    String? notes,
  }) => _guard(() async {
    final row = await _ds.recordSinglePayment(
      monthlyPaymentId: monthlyPaymentId,
      amount: amount,
      paidAt: paidAt ?? DateTime.now(),
      notes: notes,
    );
    return PaymentMapper.toTransactionEntity(row);
  }, 'تعذر تسجيل الدفعة');

  @override
  Future<Result<void>> deleteTransaction(int transactionId) async {
    try {
      return await _ds.deleteTransactionAndRecompute(transactionId) == 0
          ? const Err(NotFoundFailure('الدفعة غير موجودة'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف الدفعة'));
    }
  }

  @override
  Future<Result<MonthlyPayment>> setMonthlyExemption({
    required int monthlyPaymentId,
    required bool exempt,
    String? notes,
  }) => _writes.setMonthlyExemption(
    monthlyPaymentId: monthlyPaymentId,
    exempt: exempt,
    notes: notes,
  );

  @override
  Future<Result<String>> commitBulkPayment({
    required String batchId,
    required List<BulkPaymentAllocation> allocations,
    DateTime? paidAt,
    String? notes,
  }) => _writes.commitBulkPayment(
    batchId: batchId,
    allocations: allocations,
    paidAt: paidAt,
    notes: notes,
  );

  @override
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

  Future<Result<T>> _guard<T>(Future<T> Function() action, String msg) async {
    try {
      return Success(await action());
    } catch (_) {
      return Err(DatabaseFailure(msg));
    }
  }
}
