import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/student_progress.dart';

abstract final class StudentProgressMapper {
  static StudentProgress fromRow(StudentProgressRow row) {
    return StudentProgress(
      id: row.id,
      studentId: row.studentId,
      date: row.date,
      memorizationLevel: row.memorizationLevel,
      tajweedLevel: row.tajweedLevel,
      readingLevel: row.readingLevel,
      behaviorLevel: row.behaviorLevel,
      strengths: row.strengths,
      improvementAreas: row.improvementAreas,
      notes: row.notes,
    );
  }

  static StudentProgressTableCompanion toInsertCompanion({
    required int studentId,
    required String date,
    String? memorizationLevel,
    String? tajweedLevel,
    String? readingLevel,
    String? behaviorLevel,
    String? strengths,
    String? improvementAreas,
    String? notes,
  }) {
    return StudentProgressTableCompanion.insert(
      studentId: studentId,
      date: date,
      memorizationLevel: Value(memorizationLevel),
      tajweedLevel: Value(tajweedLevel),
      readingLevel: Value(readingLevel),
      behaviorLevel: Value(behaviorLevel),
      strengths: Value(strengths),
      improvementAreas: Value(improvementAreas),
      notes: Value(notes),
    );
  }
}
