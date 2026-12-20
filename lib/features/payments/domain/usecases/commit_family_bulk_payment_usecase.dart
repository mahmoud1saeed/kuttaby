import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/billing_calculator.dart';
import '../entities/bulk_payment_allocation.dart';
import '../repositories/payments_repository.dart';

class CommitFamilyBulkPaymentUseCase {
  const CommitFamilyBulkPaymentUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<String>> call({
    required List<BulkPaymentAllocation> allocations,
    String? batchId,
    DateTime? paidAt,
    String? notes,
  }) async {
    final positive = allocations
        .map((a) => a.copyWith(amount: BillingCalculator.roundMoney(a.amount)))
        .where((a) => a.amount > 0)
        .toList();

    if (positive.isEmpty) {
      return const Err(
        ValidationFailure('أدخل مبلغًا أكبر من صفر لطالب واحد على الأقل'),
      );
    }

    final resolvedBatchId = (batchId == null || batchId.trim().isEmpty)
        ? 'batch_${DateTime.now().microsecondsSinceEpoch}'
        : batchId.trim();
    final trimmedNotes = notes?.trim();

    return _repository.commitBulkPayment(
      batchId: resolvedBatchId,
      allocations: positive,
      paidAt: paidAt ?? DateTime.now(),
      notes: (trimmedNotes == null || trimmedNotes.isEmpty)
          ? 'دفع عائلي مجمع'
          : trimmedNotes,
    );
  }
}
