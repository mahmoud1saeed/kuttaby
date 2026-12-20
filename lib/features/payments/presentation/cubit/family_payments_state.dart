import 'package:equatable/equatable.dart';

import '../../domain/entities/bulk_batch_summary.dart';
import '../../domain/entities/monthly_payment_summary.dart';

enum FamilyPaymentsStatus { initial, loading, loaded, error }

class FamilyPaymentsState extends Equatable {
  const FamilyPaymentsState({
    this.status = FamilyPaymentsStatus.initial,
    this.monthYear = '',
    this.bills = const [],
    this.batches = const [],
    this.errorMessage,
  });

  final FamilyPaymentsStatus status;
  final String monthYear;
  final List<MonthlyPaymentSummary> bills;
  final List<BulkBatchSummary> batches;
  final String? errorMessage;

  double get totalDue => bills.fold(
    0,
    (acc, b) => b.payment.status.value == 'exempt'
        ? acc
        : acc + b.payment.requiredAmount,
  );

  double get totalPaid => bills.fold(0, (acc, b) => acc + b.payment.paidAmount);

  double get totalRemaining =>
      bills.fold(0, (acc, b) => acc + b.payment.remainingAmount);

  FamilyPaymentsState copyWith({
    FamilyPaymentsStatus? status,
    String? monthYear,
    List<MonthlyPaymentSummary>? bills,
    List<BulkBatchSummary>? batches,
    String? errorMessage,
    bool clearError = false,
  }) => FamilyPaymentsState(
    status: status ?? this.status,
    monthYear: monthYear ?? this.monthYear,
    bills: bills ?? this.bills,
    batches: batches ?? this.batches,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [status, monthYear, bills, batches, errorMessage];
}
