import '../../../../core/database/app_database.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/family.dart';
import '../../domain/entities/family_with_members.dart';
import '../../domain/repositories/families_repository.dart';
import '../datasources/families_local_datasource.dart';
import '../mappers/family_mapper.dart';

class FamiliesRepositoryImpl implements FamiliesRepository {
  const FamiliesRepositoryImpl(this._localDataSource, this._db);

  final FamiliesLocalDataSource _localDataSource;
  final AppDatabase _db;

  @override
  Future<Result<List<FamilyWithMembers>>> getFamiliesWithMembers() async {
    try {
      final families = await _localDataSource.getAllFamilies();
      final joined = await _localDataSource.getAllMembersWithSchedule();
      final membersByFamily = <int, List<FamilyMember>>{};
      for (final row in joined) {
        final student = row.readTable(_db.studentsTable);
        final schedule = row.readTable(_db.schedulesTable);
        final familyId = student.familyId;
        if (familyId == null) continue;
        final member = FamilyMapper.toMemberEntity(
          student: student,
          schedule: schedule,
        );
        membersByFamily.putIfAbsent(familyId, () => []).add(member);
      }
      return Success([
        for (final f in families)
          FamilyWithMembers(
            family: FamilyMapper.toEntity(f),
            members: membersByFamily[f.id] ?? const [],
          ),
      ]);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل العائلات'));
    }
  }

  @override
  Future<Result<FamilyWithMembers>> getFamilyById(int id) async {
    try {
      final familyRow = await _localDataSource.getFamilyById(id);
      if (familyRow == null) {
        return const Err(NotFoundFailure('العائلة غير موجودة'));
      }
      final joined = await _localDataSource.getMembersWithSchedule(id);
      final members = [
        for (final row in joined)
          FamilyMapper.toMemberEntity(
            student: row.readTable(_db.studentsTable),
            schedule: row.readTable(_db.schedulesTable),
          ),
      ];
      return Success(
        FamilyWithMembers(
          family: FamilyMapper.toEntity(familyRow),
          members: members,
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل بيانات العائلة'));
    }
  }

  @override
  Future<Result<Family>> createFamily({
    required String parentName,
    required String parentPhone,
    String? alternativePhone,
    String? relationship,
    String? notes,
  }) async {
    try {
      final id = await _localDataSource.insertFamily(
        FamilyMapper.toInsertCompanion(
          parentName: parentName,
          parentPhone: parentPhone,
          alternativePhone: alternativePhone,
          relationship: relationship,
          notes: notes,
        ),
      );
      final row = await _localDataSource.getFamilyById(id);
      if (row == null) return const Err(DatabaseFailure('تعذر قراءة العائلة'));
      return Success(FamilyMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة العائلة'));
    }
  }

  @override
  Future<Result<Family>> updateFamily(Family family) async {
    try {
      final ok = await _localDataSource.updateFamily(
        FamilyMapper.toUpdateCompanion(family),
      );
      return ok
          ? Success(family)
          : const Err(NotFoundFailure('العائلة غير موجودة'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث بيانات العائلة'));
    }
  }

  @override
  Future<Result<void>> assignStudentToFamily({
    required int studentId,
    required int? familyId,
  }) async {
    try {
      final count = await _localDataSource.assignStudentToFamily(
        studentId: studentId,
        familyId: familyId,
      );
      return count > 0
          ? const Success(null)
          : const Err(NotFoundFailure('الطالب غير موجود'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث ربط الطالب بالعائلة'));
    }
  }

  @override
  Future<Result<void>> mergeFamilies({
    required int sourceFamilyId,
    required int targetFamilyId,
  }) async {
    try {
      await _localDataSource.mergeFamilies(
        sourceFamilyId: sourceFamilyId,
        targetFamilyId: targetFamilyId,
      );
      return const Success(null);
    } on ArgumentError {
      return const Err(ValidationFailure('لا يمكن دمج العائلة مع نفسها'));
    } on StateError {
      return const Err(NotFoundFailure('إحدى العائلتين غير موجودة'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر دمج العائلتين'));
    }
  }
}
