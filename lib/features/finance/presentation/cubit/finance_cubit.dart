import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../payments/domain/entities/payment_status.dart';
import '../../../payments/domain/usecases/delete_transaction_usecase.dart';
import '../../../payments/domain/usecases/get_month_finance_overview_usecase.dart';
import '../../../payments/domain/usecases/get_month_payments_usecase.dart';
import '../../../payments/domain/usecases/record_payment_usecase.dart';
import '../../../payments/domain/usecases/set_monthly_exemption_usecase.dart';
import '../../../payments/domain/usecases/undo_bulk_payment_usecase.dart';
import 'finance_state.dart';

class FinanceCubit extends Cubit<FinanceState> {
  FinanceCubit({
    required this._getMonthOverview,
    required this._getMonthPayments,
    required this._recordPayment,
    required this._deleteTransaction,
    required this._setMonthlyExemption,
    required this._undoBulkPayment,
  }) : super(FinanceState(monthYear: MonthYearHelper.current()));

  final GetMonthFinanceOverviewUseCase _getMonthOverview;
  final GetMonthPaymentsUseCase _getMonthPayments;
  final RecordPaymentUseCase _recordPayment;
  final DeleteTransactionUseCase _deleteTransaction;
  final SetMonthlyExemptionUseCase _setMonthlyExemption;
  final UndoBulkPaymentUseCase _undoBulkPayment;

  Future<void> loadMonth([String? monthYear]) async {
    final target = monthYear ?? state.monthYear;
    emit(
      state.copyWith(
        status: FinanceStatus.loading,
        monthYear: target,
        clearError: true,
      ),
    );
    final paymentsRes = await _getMonthPayments(target);
    final overviewRes = await _getMonthOverview(target);

    paymentsRes.fold(
      onSuccess: (items) => emit(
        state.copyWith(
          status: FinanceStatus.loaded,
          payments: items,
          overview: overviewRes.dataOrNull,
        ),
      ),
      onFailure: (f) => emit(
        state.copyWith(status: FinanceStatus.error, errorMessage: f.message),
      ),
    );
  }

  void setStatusFilter(PaymentStatus? filter) {
    if (filter == null) {
      emit(state.copyWith(clearFilter: true));
    } else {
      emit(state.copyWith(statusFilter: filter));
    }
  }

  Future<String?> recordPayment({
    required int monthlyPaymentId,
    required double amount,
    String? notes,
  }) => _runAndReload(
    () => _recordPayment(
      monthlyPaymentId: monthlyPaymentId,
      amount: amount,
      notes: notes,
    ),
  );

  Future<String?> deleteTransaction(int transactionId) =>
      _runAndReload(() => _deleteTransaction(transactionId));

  Future<String?> undoBatch(String batchId) =>
      _runAndReload(() => _undoBulkPayment(batchId));

  Future<String?> toggleMonthExempt({
    required int monthlyPaymentId,
    required bool exempt,
  }) => _runAndReload(
    () => _setMonthlyExemption(
      monthlyPaymentId: monthlyPaymentId,
      exempt: exempt,
    ),
  );

  Future<String?> _runAndReload<T>(Future<Result<T>> Function() action) async {
    final res = await action();
    return res.fold(
      onSuccess: (_) async {
        await loadMonth(state.monthYear);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }
}
