import 'package:equatable/equatable.dart';

import 'student_enums.dart';

class Student extends Equatable {
  const Student({
    required this.id,
    required this.name,
    required this.createdAt,
    this.scheduleId,
    this.birthDate,
    this.phone,
    this.planId,
    this.familyId,
    this.feeType = FeeType.plan,
    this.customAmount,
    this.discountType,
    this.discountValue,
    this.notes,
    this.isActive = true,
    this.archivedAt,
  });

  final int id;
  final String name;
  final DateTime? birthDate;
  final String? phone;
  final int? scheduleId;
  final int? planId;
  final int? familyId;
  final FeeType feeType;
  final double? customAmount;
  final DiscountType? discountType;
  final double? discountValue;
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? archivedAt;

  bool get isMissingPlan => feeType == FeeType.plan && planId == null;

  String get feeLabelAr => isMissingPlan ? 'بدون باقة' : feeType.labelAr;

  Student copyWith({
    int? id,
    String? name,
    DateTime? birthDate,
    String? phone,
    int? scheduleId,
    bool clearScheduleId = false,
    int? planId,
    bool clearPlanId = false,
    int? familyId,
    bool clearFamilyId = false,
    FeeType? feeType,
    double? customAmount,
    DiscountType? discountType,
    bool clearDiscount = false,
    double? discountValue,
    String? notes,
    bool? isActive,
    DateTime? createdAt,
    DateTime? archivedAt,
    bool clearArchivedAt = false,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      phone: phone ?? this.phone,
      scheduleId: clearScheduleId ? null : (scheduleId ?? this.scheduleId),
      planId: clearPlanId ? null : (planId ?? this.planId),
      familyId: clearFamilyId ? null : (familyId ?? this.familyId),
      feeType: feeType ?? this.feeType,
      customAmount: customAmount ?? this.customAmount,
      discountType: clearDiscount ? null : (discountType ?? this.discountType),
      discountValue: clearDiscount
          ? null
          : (discountValue ?? this.discountValue),
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      archivedAt: clearArchivedAt ? null : (archivedAt ?? this.archivedAt),
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    birthDate,
    phone,
    scheduleId,
    planId,
    familyId,
    feeType,
    customAmount,
    discountType,
    discountValue,
    notes,
    isActive,
    createdAt,
    archivedAt,
  ];
}
