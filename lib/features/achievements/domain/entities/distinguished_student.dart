import 'package:equatable/equatable.dart';

import 'student_achievement.dart';

class DistinguishedStudent extends Equatable {
  const DistinguishedStudent({
    required this.studentId,
    required this.studentName,
    required this.scheduleId,
    required this.scheduleName,
    required this.isActive,
    required this.achievements,
  });

  final int studentId;
  final String studentName;
  final int scheduleId;
  final String scheduleName;
  final bool isActive;
  final List<StudentAchievement> achievements;

  @override
  List<Object?> get props => [
    studentId,
    studentName,
    scheduleId,
    scheduleName,
    isActive,
    achievements,
  ];
}
