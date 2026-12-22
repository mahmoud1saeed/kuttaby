import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../students/domain/entities/student_enums.dart';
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
      discountType: DiscountType.fromValue(row.discountType),
      discountValue: row.discountValue,
      notes: row.notes,
      createdAt: row.createdAt,
    );
  }

  static FamilyMember toMemberEntity({
    required StudentRow student,
    ScheduleRow? schedule,
  }) {
    return FamilyMember(
      studentId: student.id,
      studentName: student.name,
      scheduleId: schedule?.id,
      scheduleName: schedule?.name ?? 'بدون ميعاد',
      isActive: student.isActive,
      phone: student.phone,
    );
  }

  static FamilyWithMembers toFamilyWithMembers({
    required FamilyRow familyRow,
    required List<TypedResult> joinedRows,
    required AppDatabase db,
  }) => FamilyWithMembers(
    family: toEntity(familyRow),
    members: [
      for (final row in joinedRows)
        toMemberEntity(
          student: row.readTable(db.studentsTable),
          schedule: row.readTableOrNull(db.schedulesTable),
        ),
    ],
  );

  static List<FamilyWithMembers> toFamiliesWithMembers({
    required List<FamilyRow> families,
    required List<TypedResult> joinedRows,
    required AppDatabase db,
  }) {
    final membersByFamily = <int, List<FamilyMember>>{};
    for (final row in joinedRows) {
      final student = row.readTable(db.studentsTable);
      final familyId = student.familyId;
      if (familyId == null) continue;
      final member = toMemberEntity(
        student: student,
        schedule: row.readTableOrNull(db.schedulesTable),
      );
      membersByFamily.putIfAbsent(familyId, () => []).add(member);
    }
    return [
      for (final f in families)
        FamilyWithMembers(
          family: toEntity(f),
          members: membersByFamily[f.id] ?? const [],
        ),
    ];
  }

  static FamiliesTableCompanion toInsertCompanion({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
  }) {
    return FamiliesTableCompanion.insert(
      parentName: parentName,
      parentPhone: parentPhone,
      alternativePhone: Value(alternativePhone),
      relationship: Value(relationship),
      discountType: Value(discountType?.value),
      discountValue: Value(discountValue),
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
      discountType: Value(family.discountType?.value),
      discountValue: Value(family.discountValue),
      notes: Value(family.notes),
      createdAt: Value(family.createdAt),
    );
  }
}
