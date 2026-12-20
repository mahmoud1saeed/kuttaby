import 'package:equatable/equatable.dart';

import '../../domain/entities/monthly_payment.dart';

enum StudentPaymentsStatus { initial, loading, loaded, error }

class StudentPaymentsState extends Equatable {
  const StudentPaymentsState({
    this.status = StudentPaymentsStatus.initial,
    this.payments = const [],
    this.errorMessage,
  });

  final StudentPaymentsStatus status;
  final List<MonthlyPayment> payments;
  final String? errorMessage;

  StudentPaymentsState copyWith({
    StudentPaymentsStatus? status,
    List<MonthlyPayment>? payments,
    String? errorMessage,
    bool clearError = false,
  }) => StudentPaymentsState(
    status: status ?? this.status,
    payments: payments ?? this.payments,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [status, payments, errorMessage];
}
