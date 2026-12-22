import 'dart:async';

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
import '../../../students/domain/entities/student.dart';
import '../../../students/domain/entities/student_filter.dart';
import '../../../students/domain/usecases/get_students_usecase.dart';
import 'finance_state.dart';

class FinanceCubit extends Cubit<FinanceState> {
  FinanceCubit({
    required this._getMonthOverview,
    required this._getMonthPayments,
    required this._recordPayment,
    required this._deleteTransaction,
    required this._setMonthlyExemption,
    required this._undoBulkPayment,
    this._getStudents,
    Stream<void>? changesStream,
  }) : super(FinanceState(monthYear: MonthYearHelper.current())) {
    _changesSub = changesStream?.listen((_) => _onDbChange());
  }

  final GetMonthFinanceOverviewUseCase _getMonthOverview;
  final GetMonthPaymentsUseCase _getMonthPayments;
  final RecordPaymentUseCase _recordPayment;
  final DeleteTransactionUseCase _deleteTransaction;
  final SetMonthlyExemptionUseCase _setMonthlyExemption;
  final UndoBulkPaymentUseCase _undoBulkPayment;
  final GetStudentsUseCase? _getStudents;
  StreamSubscription<void>? _changesSub;
  Timer? _debounce;
  bool _isLoading = false;

  void _onDbChange() {
    if (isClosed || _isLoading) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 80), () {
      if (!isClosed) unawaited(loadMonth(state.monthYear, false));
    });
  }

  Future<void> loadMonth([String? monthYear, bool showLoading = true]) async {
    final target = monthYear ?? state.monthYear;
    _isLoading = true;
    if (showLoading) {
      emit(
        state.copyWith(
          status: FinanceStatus.loading,
          monthYear: target,
          clearError: true,
        ),
      );
    }
    try {
      final overviewRes = await _getMonthOverview(target);
      final paymentsRes = await _getMonthPayments(target);
      final studentsRes = await _getStudents?.call(
        const StudentFilter(isActive: true),
      );
      final unassigned = (studentsRes?.dataOrNull ?? const <Student>[])
          .where((s) => s.isMissingPlan)
          .toList();
      if (isClosed) return;
      paymentsRes.fold(
        onSuccess: (items) => emit(
          state.copyWith(
            status: FinanceStatus.loaded,
            monthYear: target,
            payments: items,
            overview: overviewRes.dataOrNull,
            unassignedStudents: unassigned,
          ),
        ),
        onFailure: (f) => emit(
          state.copyWith(status: FinanceStatus.error, errorMessage: f.message),
        ),
      );
    } finally {
      _isLoading = false;
    }
  }

  void setStatusFilter(PaymentStatus? filter) => emit(
    filter == null
        ? state.copyWith(clearFilter: true)
        : state.copyWith(statusFilter: filter),
  );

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
        await loadMonth(state.monthYear, false);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  @override
  Future<void> close() async {
    _debounce?.cancel();
    await _changesSub?.cancel();
    return super.close();
  }
}
