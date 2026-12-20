import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/family.dart';
import '../../domain/entities/family_with_members.dart';

abstract final class FamilyMapper {
  static Family toEntity(FamilyRow row) {
    return Family(
      id: row.id,
      parentName: row.parentName,
      parentPhone: row.parentPhone,
      alternativePhone: row.alternativePhone,
      relationship: row.relationship,
      notes: row.notes,
      createdAt: row.createdAt,
    );
  }

  static FamilyMember toMemberEntity({
    required StudentRow student,
    required ScheduleRow schedule,
  }) {
    return FamilyMember(
      studentId: student.id,
      studentName: student.name,
      scheduleId: schedule.id,
      scheduleName: schedule.name,
      isActive: student.isActive,
      phone: student.phone,
    );
  }

  static FamiliesTableCompanion toInsertCompanion({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    String? notes,
  }) {
    return FamiliesTableCompanion.insert(
      parentName: parentName,
      parentPhone: parentPhone,
      alternativePhone: Value(alternativePhone),
      relationship: Value(relationship),
      notes: Value(notes),
    );
  }

  static FamiliesTableCompanion toUpdateCompanion(Family family) {
    return FamiliesTableCompanion(
      id: Value(family.id),
      parentName: Value(family.parentName),
      parentPhone: Value(family.parentPhone),
      alternativePhone: Value(family.alternativePhone),
      relationship: Value(family.relationship),
      notes: Value(family.notes),
      createdAt: Value(family.createdAt),
    );
  }
}
