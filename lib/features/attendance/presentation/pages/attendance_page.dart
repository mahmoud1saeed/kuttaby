import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../cubit/attendance_cubit.dart';
import '../cubit/attendance_state.dart';
import '../widgets/attendance_body.dart';
import '../widgets/attendance_date_bar.dart';
import '../widgets/cancel_session_dialog.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({required this.scheduleId, super.key});

  final int scheduleId;

  Future<void> _pickDate(BuildContext context, String currentDate) async {
    final initial = DateTime.tryParse(currentDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null && context.mounted) {
      await context.read<AttendanceCubit>().load(
        scheduleId: scheduleId,
        date: MonthYearHelper.dateToIso(picked),
      );
    }
  }

  Future<void> _handleCancelOrReopen(
    BuildContext context,
    AttendanceState state,
  ) async {
    final cubit = context.read<AttendanceCubit>();
    if (state.detail?.isCanceled ?? false) {
      final err = await cubit.reopenSession();
      if (err != null && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(err)));
      }
      return;
    }
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const CancelSessionDialog(),
    );
    if (reason == null || !context.mounted) return;
    final err = await cubit.cancelSession(reason: reason);
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(err ?? 'تم إلغاء الحصة')));
    }
  }

  Future<void> _save(BuildContext context) async {
    final err = await context.read<AttendanceCubit>().save();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(err ?? 'تم حفظ الحضور بنجاح')));
    if (err == null) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceCubit, AttendanceState>(
      builder: (context, state) {
        final detail = state.detail;
        final isCanceled = detail?.isCanceled ?? false;
        return Scaffold(
          appBar: AppBar(title: Text(detail?.scheduleName ?? 'تسجيل الحضور')),
          body: Column(
            children: [
              AttendanceDateBar(
                date: state.date,
                isCanceled: isCanceled,
                onPickDate: () => _pickDate(context, state.date),
                onOpenPastSessions: () async {
                  final pickedDate = await context.pushNamed<String>(
                    AppRoutes.pastSessionsName,
                    pathParameters: {'scheduleId': '$scheduleId'},
                  );
                  if (pickedDate != null && context.mounted) {
                    await context.read<AttendanceCubit>().load(
                      scheduleId: scheduleId,
                      date: pickedDate,
                    );
                  }
                },
                onCancelOrReopen: () => _handleCancelOrReopen(context, state),
              ),
              AttendanceBody(
                state: state,
                onReopen: () => _handleCancelOrReopen(context, state),
                onStatusChanged: context
                    .read<AttendanceCubit>()
                    .setStudentStatus,
              ),
            ],
          ),
          bottomNavigationBar:
              isCanceled || detail == null || detail.entries.isEmpty
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: FilledButton.icon(
                      onPressed: state.status == AttendanceLoadStatus.saving
                          ? null
                          : () => _save(context),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('حفظ الحضور'),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
