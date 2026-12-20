import 'package:equatable/equatable.dart';

class Family extends Equatable {
  const Family({
    required this.id,
    required this.parentName,
    required this.parentPhone,
    this.alternativePhone,
    this.relationship,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final String parentName;
  final String parentPhone;
  final String? alternativePhone;
  final String? relationship;
  final String? notes;
  final DateTime createdAt;

  Family copyWith({
    int? id,
    String? parentName,
    String? parentPhone,
    String? alternativePhone,
    String? relationship,
    String? notes,
    DateTime? createdAt,
  }) {
    return Family(
      id: id ?? this.id,
      parentName: parentName ?? this.parentName,
      parentPhone: parentPhone ?? this.parentPhone,
      alternativePhone: alternativePhone ?? this.alternativePhone,
      relationship: relationship ?? this.relationship,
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
    notes,
    createdAt,
  ];
}
