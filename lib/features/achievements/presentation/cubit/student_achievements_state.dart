import 'package:equatable/equatable.dart';

import '../../domain/entities/student_achievement.dart';

enum StudentAchievementsStatus { initial, loading, loaded, error }

class StudentAchievementsState extends Equatable {
  const StudentAchievementsState({
    this.status = StudentAchievementsStatus.initial,
    this.achievements = const [],
    this.errorMessage,
  });

  final StudentAchievementsStatus status;
  final List<StudentAchievement> achievements;
  final String? errorMessage;

  StudentAchievementsState copyWith({
    StudentAchievementsStatus? status,
    List<StudentAchievement>? achievements,
    String? errorMessage,
    bool clearError = false,
  }) => StudentAchievementsState(
    status: status ?? this.status,
    achievements: achievements ?? this.achievements,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [status, achievements, errorMessage];
}
