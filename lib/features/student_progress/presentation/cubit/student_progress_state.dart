import 'package:equatable/equatable.dart';

import '../../../settings/domain/entities/app_settings.dart';
import '../../domain/entities/student_progress.dart';

enum StudentProgressStatus { initial, loading, loaded, error }

class StudentProgressState extends Equatable {
  const StudentProgressState({
    this.status = StudentProgressStatus.initial,
    this.entries = const [],
    this.evaluationLevels = AppSettings.defaultEvaluationLevels,
    this.errorMessage,
  });

  final StudentProgressStatus status;
  final List<StudentProgress> entries;
  final List<String> evaluationLevels;
  final String? errorMessage;

  StudentProgressState copyWith({
    StudentProgressStatus? status,
    List<StudentProgress>? entries,
    List<String>? evaluationLevels,
    String? errorMessage,
    bool clearError = false,
  }) {
    return StudentProgressState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
      evaluationLevels: evaluationLevels ?? this.evaluationLevels,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, entries, evaluationLevels, errorMessage];
}
