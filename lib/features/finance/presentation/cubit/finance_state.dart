import 'package:equatable/equatable.dart';

import '../../../payments/domain/entities/month_finance_overview.dart';
import '../../../payments/domain/entities/monthly_payment_summary.dart';
import '../../../payments/domain/entities/payment_status.dart';
import '../../../students/domain/entities/student.dart';

enum FinanceStatus { initial, loading, loaded, error }

class FinanceState extends Equatable {
  const FinanceState({
    this.status = FinanceStatus.initial,
    this.monthYear = '',
    this.overview,
    this.payments = const [],
    this.unassignedStudents = const [],
    this.statusFilter,
    this.errorMessage,
  });

  final FinanceStatus status;
  final String monthYear;
  final MonthFinanceOverview? overview;
  final List<MonthlyPaymentSummary> payments;
  final List<Student> unassignedStudents;
  final PaymentStatus? statusFilter;
  final String? errorMessage;

  List<MonthlyPaymentSummary> get filteredPayments {
    if (statusFilter == null) return payments;
    return payments.where((p) => p.payment.status == statusFilter).toList();
  }

  FinanceState copyWith({
    FinanceStatus? status,
    String? monthYear,
    MonthFinanceOverview? overview,
    List<MonthlyPaymentSummary>? payments,
    List<Student>? unassignedStudents,
    PaymentStatus? statusFilter,
    bool clearFilter = false,
    String? errorMessage,
    bool clearError = false,
  }) => FinanceState(
    status: status ?? this.status,
    monthYear: monthYear ?? this.monthYear,
    overview: overview ?? this.overview,
    payments: payments ?? this.payments,
    unassignedStudents: unassignedStudents ?? this.unassignedStudents,
    statusFilter: clearFilter ? null : (statusFilter ?? this.statusFilter),
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    status,
    monthYear,
    overview,
    payments,
    unassignedStudents,
    statusFilter,
    errorMessage,
  ];
}
