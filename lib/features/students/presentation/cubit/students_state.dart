import 'package:equatable/equatable.dart';

import '../../../achievements/domain/entities/achievement_type.dart';
import '../../../achievements/domain/entities/student_achievement.dart';
import '../../../families/domain/entities/family_with_members.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_filter.dart';

enum StudentsStatus { initial, loading, loaded, error }

class StudentsState extends Equatable {
  const StudentsState({
    this.status = StudentsStatus.initial,
    this.students = const [],
    this.schedules = const [],
    this.families = const [],
    this.plans = const [],
    this.filter = const StudentFilter(),
    this.achievementsByStudent = const {},
    this.achievementTypeFilter,
    this.errorMessage,
  });

  final StudentsStatus status;
  final List<Student> students;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final StudentFilter filter;
  final Map<int, List<StudentAchievement>> achievementsByStudent;
  final AchievementType? achievementTypeFilter;
  final String? errorMessage;

  List<StudentAchievement> achievementsFor(int studentId) {
    return achievementsByStudent[studentId] ?? const [];
  }

  List<Student> get filteredStudents {
    final type = achievementTypeFilter;
    if (type == null) return students;
    return students.where((student) {
      final list = achievementsByStudent[student.id];
      if (list == null || list.isEmpty) return false;
      return list.any((item) => item.type == type);
    }).toList();
  }

  String scheduleNameFor(int? scheduleId) {
    if (scheduleId == null) return 'بدون ميعاد';
    for (final s in schedules) {
      if (s.id == scheduleId) return s.name;
    }
    return 'غير محدد';
  }

  StudentsState copyWith({
    StudentsStatus? status,
    List<Student>? students,
    List<Schedule>? schedules,
    List<FamilyWithMembers>? families,
    List<PaymentPlan>? plans,
    StudentFilter? filter,
    Map<int, List<StudentAchievement>>? achievementsByStudent,
    AchievementType? achievementTypeFilter,
    bool clearAchievementTypeFilter = false,
    String? errorMessage,
    bool clearError = false,
  }) => StudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    schedules: schedules ?? this.schedules,
    families: families ?? this.families,
    plans: plans ?? this.plans,
    filter: filter ?? this.filter,
    achievementsByStudent: achievementsByStudent ?? this.achievementsByStudent,
    achievementTypeFilter: clearAchievementTypeFilter
        ? null
        : (achievementTypeFilter ?? this.achievementTypeFilter),
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    status,
    students,
    schedules,
    families,
    plans,
    filter,
    achievementsByStudent,
    achievementTypeFilter,
    errorMessage,
  ];
}
