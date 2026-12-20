import '../../../../core/database/app_database.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import '../../domain/entities/student_filter.dart';
import '../../domain/entities/student_profile.dart';
import '../../domain/repositories/students_repository.dart';
import '../datasources/students_local_datasource.dart';
import '../mappers/student_mapper.dart';

class StudentsRepositoryImpl implements StudentsRepository {
  const StudentsRepositoryImpl(this._localDataSource);

  final StudentsLocalDataSource _localDataSource;

  @override
  Future<Result<List<Student>>> getStudents(StudentFilter filter) async {
    try {
      final rows = await _localDataSource.getStudents(
        query: filter.query,
        scheduleId: filter.scheduleId,
        isActive: filter.isActive,
      );
      return Success(rows.map(StudentMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل قائمة الطلاب'));
    }
  }

  @override
  Future<Result<StudentProfile>> getStudentProfile(int studentId) async {
    try {
      final row = await _localDataSource.getStudentById(studentId);
      if (row == null) return const Err(NotFoundFailure('الطالب غير موجود'));
      final schedule = row.scheduleId == null
          ? null
          : await _localDataSource.getScheduleById(row.scheduleId!);
      final family = row.familyId == null
          ? null
          : await _localDataSource.getFamilyById(row.familyId!);
      final siblings = row.familyId == null
          ? const <StudentRow>[]
          : await _localDataSource.getSiblings(
              familyId: row.familyId!,
              excludeStudentId: row.id,
            );
      return Success(
        StudentMapper.toProfile(
          studentRow: row,
          scheduleRow: schedule,
          familyRow: family,
          siblingRows: siblings,
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل ملف الطالب'));
    }
  }

  @override
  Future<Result<Student>> createStudent({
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
  }) async {
    try {
      final id = await _localDataSource.insertStudent(
        StudentMapper.toInsertCompanion(
          name: name,
          scheduleId: scheduleId,
          birthDate: birthDate,
          phone: phone,
          planId: planId,
          familyId: familyId,
          feeType: feeType,
          customAmount: customAmount,
          discountType: discountType,
          discountValue: discountValue,
          notes: notes,
        ),
      );
      final row = await _localDataSource.getStudentById(id);
      return row == null
          ? const Err(DatabaseFailure('تعذر قراءة الطالب بعد إضافته'))
          : Success(StudentMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة الطالب'));
    }
  }

  @override
  Future<Result<Student>> updateStudent(Student student) async {
    try {
      final ok = await _localDataSource.updateStudent(
        StudentMapper.toUpdateCompanion(student),
      );
      return ok
          ? Success(student)
          : const Err(NotFoundFailure('الطالب غير موجود'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث بيانات الطالب'));
    }
  }

  @override
  Future<Result<void>> transferStudentSchedule({
    required int studentId,
    required int? newScheduleId,
  }) => _guardUpdate(
    () => _localDataSource.transferStudentSchedule(
      studentId: studentId,
      newScheduleId: newScheduleId,
    ),
    'تعذر نقل الطالب للموعد الجديد',
  );

  @override
  Future<Result<void>> archiveStudent(int studentId) => _guardUpdate(
    () => _localDataSource.archiveStudent(studentId, DateTime.now()),
    'تعذر أرشفة الطالب',
  );

  @override
  Future<Result<void>> restoreStudent(int studentId) => _guardUpdate(
    () => _localDataSource.restoreStudent(studentId),
    'تعذر استعادة الطالب',
  );

  Future<Result<void>> _guardUpdate(
    Future<int> Function() action,
    String errorMessage,
  ) async {
    try {
      return await action() == 0
          ? const Err(NotFoundFailure('الطالب غير موجود'))
          : const Success(null);
    } catch (_) {
      return Err(DatabaseFailure(errorMessage));
    }
  }
}
