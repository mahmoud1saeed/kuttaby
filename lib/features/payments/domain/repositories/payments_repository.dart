import '../../../../core/errors/result.dart';
import '../entities/bulk_batch_summary.dart';
import '../entities/bulk_payment_allocation.dart';
import '../entities/monthly_payment.dart';
import '../entities/monthly_payment_summary.dart';
import '../entities/payment_transaction.dart';

abstract class PaymentsRepository {
  Future<Result<int>> generateMonthBilling(String monthYear);

  Future<Result<MonthlyPayment>> generateStudentMonthBill({
    required int studentId,
    required String monthYear,
  });

  Future<Result<List<MonthlyPaymentSummary>>> getMonthPayments(
    String monthYear,
  );

  Future<Result<List<MonthlyPayment>>> getStudentPayments(int studentId);

  Future<Result<List<MonthlyPaymentSummary>>> getFamilyMonthPayments({
    required int familyId,
    required String monthYear,
  });

  Future<Result<List<PaymentTransaction>>> getTransactionsForPayment(
    int monthlyPaymentId,
  );

  Future<Result<List<BulkBatchSummary>>> getFamilyBatchesForMonth({
    required int familyId,
    required String monthYear,
  });

  Future<Result<PaymentTransaction>> recordPayment({
    required int monthlyPaymentId,
    required double amount,
    DateTime? paidAt,
    String? notes,
  });

  Future<Result<void>> deleteTransaction(int transactionId);

  Future<Result<MonthlyPayment>> setMonthlyExemption({
    required int monthlyPaymentId,
    required bool exempt,
    String? notes,
  });

  Future<Result<String>> commitBulkPayment({
    required String batchId,
    required List<BulkPaymentAllocation> allocations,
    DateTime? paidAt,
    String? notes,
  });

  Future<Result<int>> undoBulkPayment(String batchId);
}
