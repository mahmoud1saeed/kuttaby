import 'package:equatable/equatable.dart';

class PaymentTransaction extends Equatable {
  const PaymentTransaction({
    required this.id,
    required this.monthlyPaymentId,
    required this.amount,
    required this.paidAt,
    this.batchId,
    this.notes,
  });

  final int id;
  final int monthlyPaymentId;
  final String? batchId;
  final double amount;
  final DateTime paidAt;
  final String? notes;

  bool get isBulk => batchId != null && batchId!.isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    monthlyPaymentId,
    batchId,
    amount,
    paidAt,
    notes,
  ];
}
