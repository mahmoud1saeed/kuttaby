import 'package:equatable/equatable.dart';

import 'monthly_payment.dart';
import 'payment_transaction.dart';

class MonthlyPaymentSummary extends Equatable {
  const MonthlyPaymentSummary({
    required this.payment,
    required this.studentName,
    required this.scheduleId,
    required this.scheduleName,
    required this.isPermanentExempt,
    this.familyId,
    this.parentPhone,
    this.transactions = const [],
  });

  final MonthlyPayment payment;
  final String studentName;
  final int scheduleId;
  final String scheduleName;
  final int? familyId;
  final String? parentPhone;
  final bool isPermanentExempt;
  final List<PaymentTransaction> transactions;

  @override
  List<Object?> get props => [
    payment,
    studentName,
    scheduleId,
    scheduleName,
    familyId,
    parentPhone,
    isPermanentExempt,
    transactions,
  ];
}
