import '../../../../core/errors/result.dart';
import '../entities/student_progress.dart';

abstract class StudentProgressRepository {
  Future<Result<List<StudentProgress>>> getProgressForStudent(int studentId);

  /// Append-only: creates a new evaluation record without altering history.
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
  });
}
