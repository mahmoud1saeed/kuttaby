import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/bulk_payment_allocation.dart';
import '../../domain/usecases/commit_family_bulk_payment_usecase.dart';
import '../../domain/usecases/get_family_batches_for_month_usecase.dart';
import '../../domain/usecases/get_family_month_payments_usecase.dart';
import '../../domain/usecases/undo_bulk_payment_usecase.dart';
import 'family_payments_state.dart';

class FamilyPaymentsCubit extends Cubit<FamilyPaymentsState> {
  FamilyPaymentsCubit({
    required this._getFamilyBills,
    required this._getFamilyBatches,
    required this._commitBulkPayment,
    required this._undoBulkPayment,
  }) : super(const FamilyPaymentsState());

  final GetFamilyMonthPaymentsUseCase _getFamilyBills;
  final GetFamilyBatchesForMonthUseCase _getFamilyBatches;
  final CommitFamilyBulkPaymentUseCase _commitBulkPayment;
  final UndoBulkPaymentUseCase _undoBulkPayment;

  Future<void> loadFamilyMonth(int familyId, [String? monthYear]) async {
    final targetMonth =
        monthYear ??
        (state.monthYear.isEmpty ? MonthYearHelper.current() : state.monthYear);
    emit(
      state.copyWith(
        status: FamilyPaymentsStatus.loading,
        monthYear: targetMonth,
        clearError: true,
      ),
    );
    final billsRes = await _getFamilyBills(
      familyId: familyId,
      monthYear: targetMonth,
    );
    final batchesRes = await _getFamilyBatches(
      familyId: familyId,
      monthYear: targetMonth,
    );
    billsRes.fold(
      onSuccess: (bills) => emit(
        state.copyWith(
          status: FamilyPaymentsStatus.loaded,
          bills: bills,
          batches: batchesRes.dataOrNull ?? const [],
        ),
      ),
      onFailure: (f) => emit(
        state.copyWith(
          status: FamilyPaymentsStatus.error,
          errorMessage: f.message,
        ),
      ),
    );
  }

  Future<String?> commitBulk({
    required int familyId,
    required List<BulkPaymentAllocation> allocations,
    String? notes,
  }) async {
    final res = await _commitBulkPayment(
      allocations: allocations,
      notes: notes,
    );
    return res.fold(
      onSuccess: (_) async {
        await loadFamilyMonth(familyId, state.monthYear);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  Future<String?> undoBatch({
    required int familyId,
    required String batchId,
  }) async {
    final res = await _undoBulkPayment(batchId);
    return res.fold(
      onSuccess: (_) async {
        await loadFamilyMonth(familyId, state.monthYear);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }
}
