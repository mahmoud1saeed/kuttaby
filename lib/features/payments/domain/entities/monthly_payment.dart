import 'package:equatable/equatable.dart';

import 'payment_status.dart';

class MonthlyPayment extends Equatable {
  const MonthlyPayment({
    required this.id,
    required this.studentId,
    required this.monthYear,
    required this.baseAmount,
    required this.discountAmount,
    required this.requiredAmount,
    required this.paidAmount,
    required this.status,
    required this.createdAt,
    this.notes,
  });

  final int id;
  final int studentId;
  final String monthYear;
  final double baseAmount;
  final double discountAmount;
  final double requiredAmount;
  final double paidAmount;
  final PaymentStatus status;
  final String? notes;
  final DateTime createdAt;

  double get remainingAmount {
    if (status == PaymentStatus.exempt) return 0;
    final diff = requiredAmount - paidAmount;
    if (diff <= 0) return 0;
    return (diff * 100).roundToDouble() / 100;
  }

  bool get hasArrears => remainingAmount > 0 && status != PaymentStatus.exempt;

  @override
  List<Object?> get props => [
    id,
    studentId,
    monthYear,
    baseAmount,
    discountAmount,
    requiredAmount,
    paidAmount,
    status,
    notes,
    createdAt,
  ];
}
