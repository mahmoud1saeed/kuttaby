import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/attendance_enums.dart';
import '../cubit/student_attendance_cubit.dart';
import '../cubit/student_attendance_state.dart';
import 'attendance_summary_chips.dart';

class StudentAttendanceSection extends StatelessWidget {
  const StudentAttendanceSection({required this.studentId, super.key});

  final int studentId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<StudentAttendanceCubit, StudentAttendanceState>(
      builder: (context, state) {
        final month = state.monthYear.isEmpty
            ? MonthYearHelper.current()
            : state.monthYear;
        final cubit = context.read<StudentAttendanceCubit>();
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'سجل الحضور',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'الشهر السابق',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: () => cubit.loadMonth(
                      studentId: studentId,
                      monthYear: MonthYearHelper.shift(month, -1),
                    ),
                  ),
                  IconButton(
                    tooltip: 'الشهر التالي',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: () => cubit.loadMonth(
                      studentId: studentId,
                      monthYear: MonthYearHelper.shift(month, 1),
                    ),
                  ),
                ],
              ),
              if (state.status == StudentAttendanceStatus.initial ||
                  state.status == StudentAttendanceStatus.loading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.status == StudentAttendanceStatus.error)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(state.errorMessage ?? 'تعذر تحميل سجل الحضور'),
                  trailing: TextButton(
                    onPressed: () =>
                        cubit.loadMonth(studentId: studentId, monthYear: month),
                    child: const Text('إعادة المحاولة'),
                  ),
                )
              else if (state.summary == null || state.summary!.records.isEmpty)
                Text(
                  '${MonthYearHelper.labelAr(month)} • لا توجد حصص',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else ...[
                Text(
                  MonthYearHelper.labelAr(month),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                AttendanceSummaryChips(
                  presentCount: state.summary!.presentCount,
                  absentCount: state.summary!.absentCount,
                  excusedCount: state.summary!.excusedCount,
                ),
                const Divider(height: 20),
                for (final record in state.summary!.records)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text(record.date),
                        const Spacer(),
                        Text(
                          record.status.labelAr,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: switch (record.status) {
                              AttendanceStatus.present => AppColors.success,
                              AttendanceStatus.absent => AppColors.error,
                              AttendanceStatus.excused => AppColors.warning,
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        );
      },
    );
  }
}
