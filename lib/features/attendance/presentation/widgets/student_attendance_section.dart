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
    return BlocBuilder<StudentAttendanceCubit, StudentAttendanceState>(
      builder: (context, state) {
        final month = state.monthYear.isEmpty
            ? MonthYearHelper.current()
            : state.monthYear;
        final cubit = context.read<StudentAttendanceCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'سجل الحضور',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'الشهر السابق',
                  icon: const Icon(Icons.chevron_right_rounded),
                  onPressed: () => cubit.loadMonth(
                    studentId: studentId,
                    monthYear: MonthYearHelper.shift(month, -1),
                  ),
                ),
                Text(MonthYearHelper.labelAr(month)),
                IconButton(
                  tooltip: 'الشهر التالي',
                  icon: const Icon(Icons.chevron_left_rounded),
                  onPressed: () => cubit.loadMonth(
                    studentId: studentId,
                    monthYear: MonthYearHelper.shift(month, 1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (state.status == StudentAttendanceStatus.initial ||
                state.status == StudentAttendanceStatus.loading)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state.status == StudentAttendanceStatus.error)
              Card(
                child: ListTile(
                  title: Text(state.errorMessage ?? 'تعذر تحميل سجل الحضور'),
                  trailing: TextButton(
                    onPressed: () =>
                        cubit.loadMonth(studentId: studentId, monthYear: month),
                    child: const Text('إعادة المحاولة'),
                  ),
                ),
              )
            else if (state.summary == null || state.summary!.records.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('لا توجد حصص مسجلة لهذا الشهر (الحضور اختياري).'),
                ),
              )
            else
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                    AttendanceStatus.present =>
                                      AppColors.success,
                                    AttendanceStatus.absent => AppColors.error,
                                    AttendanceStatus.excused =>
                                      AppColors.warning,
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
