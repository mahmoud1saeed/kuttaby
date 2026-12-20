import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/update/github_update_service.dart';
import '../../../../core/update/update_available_dialog.dart';
import '../../../attendance/presentation/widgets/dashboard_absence_alerts_card.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';
import '../widgets/dashboard_latest_notes.dart';
import '../widgets/dashboard_quick_actions.dart';
import '../widgets/dashboard_summary_row.dart';
import '../widgets/dashboard_today_schedules.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkForUpdate());
  }

  Future<void> _checkForUpdate() async {
    final service = sl<GithubUpdateService>();
    final info = await service.checkForUpdateOnce();
    if (info != null && mounted) {
      await UpdateAvailableDialog.show(context, info: info, service: service);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(state.kuttabName)),
          body: state.status == DashboardStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () =>
                      context.read<DashboardCubit>().loadDashboard(),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      DashboardSummaryRow(
                        activeStudentsCount: state.activeStudentsCount,
                        familiesCount: state.familiesCount,
                        schedulesCount: state.activeSchedules.length,
                      ),
                      if (state.absenceAlerts.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        DashboardAbsenceAlertsCard(
                          alerts: state.absenceAlerts,
                          onStudentTap: (studentId) => context.pushNamed(
                            AppRoutes.studentProfileName,
                            pathParameters: {'studentId': '$studentId'},
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      DashboardQuickActions(
                        onOpenStudents: () =>
                            context.goNamed(AppRoutes.studentsName),
                        onOpenSchedules: () =>
                            context.pushNamed(AppRoutes.schedulesName),
                      ),
                      const SizedBox(height: 12),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.workspace_premium_rounded),
                          title: const Text('الخاتمون والمجازون'),
                          subtitle: const Text(
                            'عرض وتصفية الطلاب حسب الختمة والإجازة والرواية',
                          ),
                          trailing: const Icon(Icons.chevron_left_rounded),
                          onTap: () => context.pushNamed(
                            AppRoutes.distinguishedStudentsName,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      DashboardTodaySchedules(
                        schedules: state.activeSchedules,
                        onTakeAttendance: (schedule) async {
                          await context.pushNamed(
                            AppRoutes.attendanceName,
                            pathParameters: {'scheduleId': '${schedule.id}'},
                          );
                          if (context.mounted) {
                            await context
                                .read<DashboardCubit>()
                                .loadDashboard();
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      DashboardLatestNotes(
                        notes: state.latestNotes,
                        onNoteTap: (note) => context.pushNamed(
                          AppRoutes.studentProfileName,
                          pathParameters: {
                            'studentId': note.studentId.toString(),
                          },
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
