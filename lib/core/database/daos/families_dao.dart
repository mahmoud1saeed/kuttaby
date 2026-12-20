import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/families_table.dart';
import '../tables/schedules_table.dart';
import '../tables/students_table.dart';

part 'families_dao.g.dart';

@DriftAccessor(tables: [FamiliesTable, StudentsTable, SchedulesTable])
class FamiliesDao extends DatabaseAccessor<AppDatabase>
    with _$FamiliesDaoMixin {
  FamiliesDao(super.db);

  Future<List<FamilyRow>> getAllFamilies() {
    return (select(
      familiesTable,
    )..orderBy([(t) => OrderingTerm.asc(t.parentName)])).get();
  }

  Future<FamilyRow?> getFamilyById(int id) {
    return (select(
      familiesTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertFamily(FamiliesTableCompanion entry) {
    return into(familiesTable).insert(entry);
  }

  Future<bool> updateFamily(FamiliesTableCompanion entry) {
    return update(familiesTable).replace(entry);
  }

  Future<List<TypedResult>> getMembersWithSchedule(int familyId) {
    final query =
        select(studentsTable).join([
            innerJoin(
              schedulesTable,
              schedulesTable.id.equalsExp(studentsTable.scheduleId),
            ),
          ])
          ..where(studentsTable.familyId.equals(familyId))
          ..orderBy([
            OrderingTerm.desc(studentsTable.isActive),
            OrderingTerm.asc(studentsTable.name),
          ]);
    return query.get();
  }

  Future<List<TypedResult>> getAllMembersWithSchedule() {
    final query =
        select(studentsTable).join([
            innerJoin(
              schedulesTable,
              schedulesTable.id.equalsExp(studentsTable.scheduleId),
            ),
          ])
          ..where(studentsTable.familyId.isNotNull())
          ..orderBy([
            OrderingTerm.desc(studentsTable.isActive),
            OrderingTerm.asc(studentsTable.name),
          ]);
    return query.get();
  }

  Future<int> assignStudentToFamily({
    required int studentId,
    required int? familyId,
  }) {
    return (update(studentsTable)..where((t) => t.id.equals(studentId))).write(
      StudentsTableCompanion(familyId: Value(familyId)),
    );
  }

  /// Atomically moves all students from [sourceFamilyId] into [targetFamilyId],
  /// preserves non-empty secondary metadata, and deletes the source family row.
  Future<void> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) {
    if (sourceFamilyId == targetFamilyId) {
      throw ArgumentError('Cannot merge a family with itself.');
    }

    return transaction(() async {
      final source = await getFamilyById(sourceFamilyId);
      final target = await getFamilyById(targetFamilyId);
      if (source == null || target == null) {
        throw StateError('Source or target family not found.');
      }

      await (update(studentsTable)
            ..where((t) => t.familyId.equals(sourceFamilyId)))
          .write(StudentsTableCompanion(familyId: Value(targetFamilyId)));

      final mergedAltPhone =
          (target.alternativePhone?.trim().isNotEmpty ?? false)
          ? target.alternativePhone
          : (source.alternativePhone?.trim().isNotEmpty ?? false)
          ? source.alternativePhone
          : source.parentPhone;

      final noteParts = <String>[
        if (target.notes?.trim().isNotEmpty ?? false) target.notes!.trim(),
        if (source.notes?.trim().isNotEmpty ?? false) source.notes!.trim(),
      ];
      final mergedNotes = noteParts.isEmpty ? null : noteParts.join('\n');

      await (update(
        familiesTable,
      )..where((t) => t.id.equals(targetFamilyId))).write(
        FamiliesTableCompanion(
          alternativePhone: Value(mergedAltPhone),
          notes: Value(mergedNotes),
        ),
      );

      await (delete(
        familiesTable,
      )..where((t) => t.id.equals(sourceFamilyId))).go();
    });
  }
}
