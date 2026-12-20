import 'package:equatable/equatable.dart';

class PaymentPlan extends Equatable {
  const PaymentPlan({
    required this.id,
    required this.name,
    required this.defaultAmount,
    this.daysPerWeek,
    this.description,
    this.isActive = true,
  });

  final int id;
  final String name;
  final double defaultAmount;
  final int? daysPerWeek;
  final String? description;
  final bool isActive;

  PaymentPlan copyWith({
    int? id,
    String? name,
    double? defaultAmount,
    int? daysPerWeek,
    bool clearDaysPerWeek = false,
    String? description,
    bool clearDescription = false,
    bool? isActive,
  }) {
    return PaymentPlan(
      id: id ?? this.id,
      name: name ?? this.name,
      defaultAmount: defaultAmount ?? this.defaultAmount,
      daysPerWeek: clearDaysPerWeek ? null : (daysPerWeek ?? this.daysPerWeek),
      description: clearDescription ? null : (description ?? this.description),
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    defaultAmount,
    daysPerWeek,
    description,
    isActive,
  ];
}
