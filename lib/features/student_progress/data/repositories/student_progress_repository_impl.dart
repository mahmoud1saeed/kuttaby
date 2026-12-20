import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/student_progress.dart';
import '../../domain/repositories/student_progress_repository.dart';
import '../datasources/student_progress_local_datasource.dart';
import '../mappers/student_progress_mapper.dart';

class StudentProgressRepositoryImpl implements StudentProgressRepository {
  const StudentProgressRepositoryImpl(this._localDataSource);

  final StudentProgressLocalDataSource _localDataSource;

  @override
  Future<Result<List<StudentProgress>>> getProgressForStudent(
    int studentId,
  ) async {
    try {
      final rows = await _localDataSource.getProgressForStudent(studentId);
      return Success(rows.map(StudentProgressMapper.fromRow).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل سجل المتابعة التعليمية'));
    }
  }

  @override
  Future<Result<StudentProgress>> addProgress({
    required int studentId,
    required String date,
    String? memorizationLevel,
    String? tajweedLevel,
    String? readingLevel,
    String? behaviorLevel,
    String? strengths,
    String? improvementAreas,
    String? notes,
  }) async {
    try {
      final id = await _localDataSource.insertProgress(
        StudentProgressMapper.toInsertCompanion(
          studentId: studentId,
          date: date,
          memorizationLevel: memorizationLevel,
          tajweedLevel: tajweedLevel,
          readingLevel: readingLevel,
          behaviorLevel: behaviorLevel,
          strengths: strengths,
          improvementAreas: improvementAreas,
          notes: notes,
        ),
      );
      return Success(
        StudentProgress(
          id: id,
          studentId: studentId,
          date: date,
          memorizationLevel: memorizationLevel,
          tajweedLevel: tajweedLevel,
          readingLevel: readingLevel,
          behaviorLevel: behaviorLevel,
          strengths: strengths,
          improvementAreas: improvementAreas,
          notes: notes,
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حفظ التقييم التعليمي'));
    }
  }
}
