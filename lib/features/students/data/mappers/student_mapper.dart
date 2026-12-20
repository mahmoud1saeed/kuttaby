import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../families/data/mappers/family_mapper.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import '../../domain/entities/student_profile.dart';

abstract final class StudentMapper {
  static Student toEntity(StudentRow row) => Student(
    id: row.id,
    name: row.name,
    birthDate: row.birthDate,
    phone: row.phone,
    scheduleId: row.scheduleId,
    planId: row.planId,
    familyId: row.familyId,
    feeType: FeeType.fromValue(row.feeType),
    customAmount: row.customAmount,
    discountType: DiscountType.fromValue(row.discountType),
    discountValue: row.discountValue,
    notes: row.notes,
    isActive: row.isActive,
    createdAt: row.createdAt,
    archivedAt: row.archivedAt,
  );

  static StudentProfile toProfile({
    required StudentRow studentRow,
    required ScheduleRow? scheduleRow,
    required FamilyRow? familyRow,
    required List<StudentRow> siblingRows,
  }) => StudentProfile(
    student: toEntity(studentRow),
    scheduleName: scheduleRow?.name ?? 'بدون ميعاد',
    family: familyRow == null ? null : FamilyMapper.toEntity(familyRow),
    siblings: siblingRows.map(toEntity).toList(),
  );

  static StudentsTableCompanion toInsertCompanion({
    required String name,
    int? scheduleId,
    DateTime? birthDate,
    String? phone,
    int? planId,
    int? familyId,
    FeeType feeType = FeeType.plan,
    double? customAmount,
    DiscountType? discountType,
    double? discountValue,
    String? notes,
    DateTime? createdAt,
  }) => StudentsTableCompanion.insert(
    name: name,
    scheduleId: Value(scheduleId),
    birthDate: Value(birthDate),
    phone: Value(phone),
    planId: Value(planId),
    familyId: Value(familyId),
    feeType: Value(feeType.value),
    customAmount: Value(customAmount),
    discountType: Value(discountType?.value),
    discountValue: Value(discountValue),
    notes: Value(notes),
    createdAt: createdAt == null ? const Value.absent() : Value(createdAt),
  );

  static StudentsTableCompanion toUpdateCompanion(Student s) =>
      StudentsTableCompanion(
        id: Value(s.id),
        name: Value(s.name),
        birthDate: Value(s.birthDate),
        phone: Value(s.phone),
        scheduleId: Value(s.scheduleId),
        planId: Value(s.planId),
        familyId: Value(s.familyId),
        feeType: Value(s.feeType.value),
        customAmount: Value(s.customAmount),
        discountType: Value(s.discountType?.value),
        discountValue: Value(s.discountValue),
        notes: Value(s.notes),
        isActive: Value(s.isActive),
        createdAt: Value(s.createdAt),
        archivedAt: Value(s.archivedAt),
      );
}
