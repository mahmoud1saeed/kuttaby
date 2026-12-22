import 'package:equatable/equatable.dart';

import '../../../students/domain/entities/student_enums.dart';

class Family extends Equatable {
  const Family({
    required this.id,
    required this.parentName,
    required this.parentPhone,
    this.alternativePhone,
    this.relationship,
    this.discountType,
    this.discountValue,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final String parentName;
  final String parentPhone;
  final String? alternativePhone;
  final String? relationship;
  final DiscountType? discountType;
  final double? discountValue;
  final String? notes;
  final DateTime createdAt;

  Family copyWith({
    int? id,
    String? parentName,
    String? parentPhone,
    String? alternativePhone,
    String? relationship,
    DiscountType? discountType,
    bool clearDiscount = false,
    double? discountValue,
    String? notes,
    DateTime? createdAt,
  }) {
    return Family(
      id: id ?? this.id,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      alternativePhone: alternativePhone ?? this.alternativePhone,
      relationship: relationship ?? this.relationship,
      discountType: clearDiscount ? null : (discountType ?? this.discountType),
      discountValue: clearDiscount
          ? null
          : (discountValue ?? this.discountValue),
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    parentName,
    parentPhone,
    alternativePhone,
    relationship,
    discountType,
    discountValue,
    notes,
    createdAt,
  ];
}
