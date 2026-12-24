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
import '../widgets/dashboard_summary_row.dart';
import '../widgets/dashboard_today_schedules.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _weekdays = [
    'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد',
  ];
  static const _months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];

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

  String _formatTodayArabic() {
    final now = DateTime.now();
    return '${_weekdays[now.weekday - 1]}، ${now.day} ${_months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 68,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.kuttabName,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _formatTodayArabic(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          body: state.status == DashboardStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () =>
                      context.read<DashboardCubit>().loadDashboard(),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      DashboardSummaryRow(
                        activeStudentsCount: state.activeStudentsCount,
                        familiesCount: state.familiesCount,
                        schedulesCount: state.activeSchedules.length,
                      ),
                      if (state.absenceAlerts.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        DashboardAbsenceAlertsCard(
                          alerts: state.absenceAlerts,
                          onStudentTap: (studentId) => context.pushNamed(
                            AppRoutes.studentProfileName,
                            pathParameters: {'studentId': '$studentId'},
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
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
                      const SizedBox(height: 22),
                      DashboardLatestNotes(
                        notes: state.latestNotes,
                        studentNames: state.studentNames,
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
