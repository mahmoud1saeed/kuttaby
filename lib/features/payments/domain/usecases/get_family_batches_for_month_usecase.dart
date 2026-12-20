import '../../../../core/errors/result.dart';
import '../entities/bulk_batch_summary.dart';
import '../repositories/payments_repository.dart';

class GetFamilyBatchesForMonthUseCase {
  const GetFamilyBatchesForMonthUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<List<BulkBatchSummary>>> call({
    required int familyId,
    required String monthYear,
  }) {
    return _repository.getFamilyBatchesForMonth(
      familyId: familyId,
      monthYear: monthYear,
    );
  }
}
