import 'package:equatable/equatable.dart';

import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../../students/domain/entities/student.dart';
import '../../domain/entities/family_with_members.dart';

class FamilyAddStudentState extends Equatable {
  const FamilyAddStudentState({
    this.loading = false,
    this.unlinkedStudents = const [],
    this.schedules = const [],
    this.families = const [],
    this.plans = const [],
    this.errorMessage,
  });

  final bool loading;
  final List<Student> unlinkedStudents;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final String? errorMessage;

  FamilyAddStudentState copyWith({
    bool? loading,
    List<Student>? unlinkedStudents,
    List<Schedule>? schedules,
    List<FamilyWithMembers>? families,
    List<PaymentPlan>? plans,
    String? errorMessage,
    bool clearError = false,
  }) => FamilyAddStudentState(
    loading: loading ?? this.loading,
    unlinkedStudents: unlinkedStudents ?? this.unlinkedStudents,
    schedules: schedules ?? this.schedules,
    families: families ?? this.families,
    plans: plans ?? this.plans,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    loading,
    unlinkedStudents,
    schedules,
    families,
    plans,
    errorMessage,
  ];
}
