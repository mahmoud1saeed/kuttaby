import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student_progress.dart';
import '../repositories/student_progress_repository.dart';

class AddStudentProgressUseCase {
  const AddStudentProgressUseCase(this._repository);

  final StudentProgressRepository _repository;

  static final RegExp _isoDatePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  Future<Result<StudentProgress>> call({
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
    final trimmedDate = date.trim();
    if (!_isoDatePattern.hasMatch(trimmedDate)) {
      return const Err(ValidationFailure('تاريخ التقييم غير صالح'));
    }

    final mem = _clean(memorizationLevel);
    final taj = _clean(tajweedLevel);
    final read = _clean(readingLevel);
    final beh = _clean(behaviorLevel);
    final str = _clean(strengths);
    final imp = _clean(improvementAreas);
    final note = _clean(notes);

    final candidate = StudentProgress(
      id: 0,
      studentId: studentId,
      date: trimmedDate,
      memorizationLevel: mem,
      tajweedLevel: taj,
      readingLevel: read,
      behaviorLevel: beh,
      strengths: str,
      improvementAreas: imp,
      notes: note,
    );
    if (!candidate.hasAnyField) {
      return const Err(
        ValidationFailure('اختر تقييمًا واحدًا أو أضف ملاحظة واحدة على الأقل'),
      );
    }

    return _repository.addProgress(
      studentId: studentId,
      date: trimmedDate,
      memorizationLevel: mem,
      tajweedLevel: taj,
      readingLevel: read,
      behaviorLevel: beh,
      strengths: str,
      improvementAreas: imp,
      notes: note,
    );
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
