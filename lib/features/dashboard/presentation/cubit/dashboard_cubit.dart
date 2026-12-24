import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../../attendance/domain/usecases/get_absence_alerts_usecase.dart';
import '../../../families/domain/usecases/get_families_usecase.dart';
import '../../../payments/domain/usecases/get_month_finance_overview_usecase.dart';
import '../../../schedules/domain/usecases/get_schedules_usecase.dart';
import '../../../settings/domain/usecases/get_app_settings_usecase.dart';
import '../../../student_notes/domain/usecases/get_latest_notes_usecase.dart';
import '../../../students/domain/entities/student_filter.dart';
import '../../../students/domain/usecases/get_students_usecase.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit({
    required this._getSettings,
    required this._getStudents,
    required this._getFamilies,
    required this._getSchedules,
    required this._getLatestNotes,
    required this._getMonthOverview,
    required this._getAbsenceAlerts,
  }) : super(const DashboardState());

  final GetAppSettingsUseCase _getSettings;
  final GetStudentsUseCase _getStudents;
  final GetFamiliesUseCase _getFamilies;
  final GetSchedulesUseCase _getSchedules;
  final GetLatestNotesUseCase _getLatestNotes;
  final GetMonthFinanceOverviewUseCase _getMonthOverview;
  final GetAbsenceAlertsUseCase _getAbsenceAlerts;

  Future<void> loadDashboard() async {
    emit(state.copyWith(status: DashboardStatus.loading, clearError: true));
    final settingsRes = await _getSettings();
    final threshold = settingsRes.dataOrNull?.absenceAlertThreshold ?? 3;
    final studentsRes = await _getStudents(const StudentFilter(isActive: null));
    final allStudents = studentsRes.dataOrNull ?? const [];
    final activeStudentsCount = allStudents.where((s) => s.isActive).length;
    final studentNames = {for (final s in allStudents) s.id: s.name};
    final familiesRes = await _getFamilies();
    final schedulesRes = await _getSchedules(activeOnly: true);
    final notesRes = await _getLatestNotes(limit: 5);
    final financeRes = await _getMonthOverview(MonthYearHelper.current());
    final alertsRes = await _getAbsenceAlerts(threshold: threshold);

    emit(
      state.copyWith(
        status: DashboardStatus.loaded,
        kuttabName: settingsRes.dataOrNull?.kuttabName ?? 'كُتّابي',
        activeStudentsCount: activeStudentsCount,
        familiesCount: familiesRes.dataOrNull?.length ?? 0,
        activeSchedules: schedulesRes.dataOrNull ?? const [],
        latestNotes: notesRes.dataOrNull ?? const [],
        studentNames: studentNames,
        absenceAlerts: alertsRes.dataOrNull ?? const [],
        financeOverview: financeRes.dataOrNull,
      ),
    );
  }
}
