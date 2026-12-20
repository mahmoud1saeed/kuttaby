import 'package:equatable/equatable.dart';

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
    this.errorMessage,
  });

  final StudentsStatus status;
  final List<Student> students;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final StudentFilter filter;
  final String? errorMessage;

  String scheduleNameFor(int scheduleId) {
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
    String? errorMessage,
    bool clearError = false,
  }) => StudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    schedules: schedules ?? this.schedules,
    families: families ?? this.families,
    plans: plans ?? this.plans,
    filter: filter ?? this.filter,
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
    errorMessage,
  ];
}
