import 'package:equatable/equatable.dart';

import '../../../attendance/domain/entities/absence_alert.dart';
import '../../../payments/domain/entities/month_finance_overview.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../../student_notes/domain/entities/student_note.dart';

enum DashboardStatus { initial, loading, loaded, error }

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.kuttabName = 'كُتّابي',
    this.activeStudentsCount = 0,
    this.familiesCount = 0,
    this.activeSchedules = const [],
    this.latestNotes = const [],
    this.studentNames = const {},
    this.absenceAlerts = const [],
    this.financeOverview,
    this.errorMessage,
  });

  final DashboardStatus status;
  final String kuttabName;
  final int activeStudentsCount;
  final int familiesCount;
  final List<Schedule> activeSchedules;
  final List<StudentNote> latestNotes;
  final Map<int, String> studentNames;
  final List<AbsenceAlert> absenceAlerts;
  final MonthFinanceOverview? financeOverview;
  final String? errorMessage;

  DashboardState copyWith({
    DashboardStatus? status,
    String? kuttabName,
    int? activeStudentsCount,
    int? familiesCount,
    List<Schedule>? activeSchedules,
    List<StudentNote>? latestNotes,
    Map<int, String>? studentNames,
    List<AbsenceAlert>? absenceAlerts,
    MonthFinanceOverview? financeOverview,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardState(
      status: status ?? this.status,
      kuttabName: kuttabName ?? this.kuttabName,
      activeStudentsCount: activeStudentsCount ?? this.activeStudentsCount,
      familiesCount: familiesCount ?? this.familiesCount,
      activeSchedules: activeSchedules ?? this.activeSchedules,
      latestNotes: latestNotes ?? this.latestNotes,
      studentNames: studentNames ?? this.studentNames,
      absenceAlerts: absenceAlerts ?? this.absenceAlerts,
      financeOverview: financeOverview ?? this.financeOverview,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    kuttabName,
    activeStudentsCount,
    familiesCount,
    activeSchedules,
    latestNotes,
    studentNames,
    absenceAlerts,
    financeOverview,
    errorMessage,
  ];
}
