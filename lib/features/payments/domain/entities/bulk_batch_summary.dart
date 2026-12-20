import 'package:equatable/equatable.dart';

class BulkBatchSummary extends Equatable {
  const BulkBatchSummary({
    required this.batchId,
    required this.totalAmount,
    required this.paidAt,
    required this.count,
  });

  final String batchId;
  final double totalAmount;
  final DateTime paidAt;
  final int count;

  @override
  List<Object?> get props => [batchId, totalAmount, paidAt, count];
}
