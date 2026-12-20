import 'package:flutter/material.dart';

import '../../domain/entities/attendance_enums.dart';
import '../cubit/attendance_state.dart';
import 'attendance_student_row.dart';
import 'attendance_summary_chips.dart';
import 'canceled_session_banner.dart';

class AttendanceBody extends StatelessWidget {
  const AttendanceBody({
    required this.state,
    required this.onReopen,
    required this.onStatusChanged,
    super.key,
  });

  final AttendanceState state;
  final VoidCallback onReopen;
  final void Function(int studentId, AttendanceStatus status) onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final detail = state.detail;
    if (state.status == AttendanceLoadStatus.loading) {
      return const Expanded(child: Center(child: CircularProgressIndicator()));
    }
    if (detail == null) {
      return Expanded(
        child: Center(child: Text(state.errorMessage ?? 'تعذر تحميل الحضور')),
      );
    }
    if (detail.isCanceled) {
      return CanceledSessionBanner(
        reason: detail.session?.cancellationReason,
        onReopen: onReopen,
      );
    }
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: AttendanceSummaryChips(
              presentCount: state.presentCount,
              absentCount: state.absentCount,
              excusedCount: state.excusedCount,
            ),
          ),
          Expanded(
            child: detail.entries.isEmpty
                ? const Center(child: Text('لا يوجد طلاب نشطون في هذا الموعد.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    itemCount: detail.entries.length,
                    itemBuilder: (_, index) {
                      final entry = detail.entries[index];
                      return AttendanceStudentRow(
                        studentName: entry.studentName,
                        status:
                            state.draftStatuses[entry.studentId] ??
                            entry.status,
                        isActive: entry.isActive,
                        onChanged: (next) =>
                            onStatusChanged(entry.studentId, next),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
