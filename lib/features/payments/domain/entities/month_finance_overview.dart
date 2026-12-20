import 'package:equatable/equatable.dart';

class MonthFinanceOverview extends Equatable {
  const MonthFinanceOverview({
    required this.monthYear,
    required this.totalDue,
    required this.totalCollected,
    required this.totalRemaining,
    required this.totalExpenses,
    required this.fullCount,
    required this.partialCount,
    required this.unpaidCount,
    required this.exemptCount,
  });

  final String monthYear;
  final double totalDue;
  final double totalCollected;
  final double totalRemaining;
  final double totalExpenses;
  final int fullCount;
  final int partialCount;
  final int unpaidCount;
  final int exemptCount;

  double get netIncome =>
      ((totalCollected - totalExpenses) * 100).roundToDouble() / 100;

  @override
  List<Object?> get props => [
    monthYear,
    totalDue,
    totalCollected,
    totalRemaining,
    totalExpenses,
    fullCount,
    partialCount,
    unpaidCount,
    exemptCount,
  ];
}
