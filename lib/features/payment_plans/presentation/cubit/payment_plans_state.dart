import 'package:equatable/equatable.dart';

import '../../domain/entities/payment_plan.dart';

enum PaymentPlansStatus { initial, loading, loaded, error }

class PaymentPlansState extends Equatable {
  const PaymentPlansState({
    this.status = PaymentPlansStatus.initial,
    this.plans = const [],
    this.errorMessage,
  });

  final PaymentPlansStatus status;
  final List<PaymentPlan> plans;
  final String? errorMessage;

  PaymentPlansState copyWith({
    PaymentPlansStatus? status,
    List<PaymentPlan>? plans,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PaymentPlansState(
      status: status ?? this.status,
      plans: plans ?? this.plans,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, plans, errorMessage];
}
