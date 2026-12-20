import 'package:equatable/equatable.dart';

class BulkPaymentAllocation extends Equatable {
  const BulkPaymentAllocation({
    required this.monthlyPaymentId,
    required this.studentId,
    required this.studentName,
    required this.remainingBefore,
    required this.amount,
  });

  final int monthlyPaymentId;
  final int studentId;
  final String studentName;
  final double remainingBefore;
  final double amount;

  BulkPaymentAllocation copyWith({double? amount}) => BulkPaymentAllocation(
    monthlyPaymentId: monthlyPaymentId,
    studentId: studentId,
    studentName: studentName,
    remainingBefore: remainingBefore,
    amount: amount ?? this.amount,
  );

  @override
  List<Object?> get props => [
    monthlyPaymentId,
    studentId,
    studentName,
    remainingBefore,
    amount,
  ];
}
