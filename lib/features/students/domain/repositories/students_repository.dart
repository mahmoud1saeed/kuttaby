import '../../../../core/errors/result.dart';
import '../entities/student.dart';
import '../entities/student_enums.dart';
import '../entities/student_filter.dart';
import '../entities/student_profile.dart';

abstract class StudentsRepository {
  Future<Result<List<Student>>> getStudents(StudentFilter filter);

  Future<Result<StudentProfile>> getStudentProfile(int studentId);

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
    DateTime? createdAt,
  });

  Future<Result<Student>> updateStudent(Student student);

  Future<Result<void>> transferStudentSchedule({
    required int studentId,
    required int? newScheduleId,
  });

  Future<Result<void>> archiveStudent(int studentId);

  Future<Result<void>> restoreStudent(int studentId);

  Future<Result<void>> deleteStudent(int studentId);
}
