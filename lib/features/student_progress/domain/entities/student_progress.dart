import 'package:equatable/equatable.dart';

class StudentProgress extends Equatable {
  const StudentProgress({
    required this.id,
    required this.studentId,
    required this.date,
    this.memorizationLevel,
    this.tajweedLevel,
    this.readingLevel,
    this.behaviorLevel,
    this.strengths,
    this.improvementAreas,
    this.notes,
  });

  final int id;
  final int studentId;
  final String date;
  final String? memorizationLevel;
  final String? tajweedLevel;
  final String? readingLevel;
  final String? behaviorLevel;
  final String? strengths;
  final String? improvementAreas;
  final String? notes;

  bool get hasAnyField =>
      _hasValue(memorizationLevel) ||
      _hasValue(tajweedLevel) ||
      _hasValue(readingLevel) ||
      _hasValue(behaviorLevel) ||
      _hasValue(strengths) ||
      _hasValue(improvementAreas) ||
      _hasValue(notes);

  static bool _hasValue(String? value) =>
      value != null && value.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    studentId,
    date,
    memorizationLevel,
    tajweedLevel,
    readingLevel,
    behaviorLevel,
    strengths,
    improvementAreas,
    notes,
  ];
}
