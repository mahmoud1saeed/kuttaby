import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../attendance/presentation/cubit/student_attendance_cubit.dart';
import '../../../attendance/presentation/cubit/student_attendance_state.dart';
import '../../../payments/presentation/cubit/student_payments_cubit.dart';
import '../../../payments/presentation/cubit/student_payments_state.dart';
import '../cubit/student_profile_cubit.dart';
import '../cubit/student_profile_state.dart';
import '../widgets/student_profile_actions.dart';
import '../widgets/student_profile_body.dart';

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({required this.studentId, super.key});

  final int studentId;

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}

class _StudentProfilePageState extends State<StudentProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _ensureHistoryLoaded());
  }

  void _ensureHistoryLoaded() {
    if (!mounted) {
      return;
    }
    final payments = context.read<StudentPaymentsCubit>();
    if (payments.state.status == StudentPaymentsStatus.initial) {
      payments.loadStudentPayments(widget.studentId);
    }
    final attendance = context.read<StudentAttendanceCubit>();
    if (attendance.state.status == StudentAttendanceStatus.initial) {
      attendance.loadMonth(studentId: widget.studentId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudentProfileCubit, StudentProfileState>(
      builder: (context, state) {
        final profile = state.profile;
        return Scaffold(
          appBar: AppBar(
            title: Text(profile?.student.name ?? 'ملف الطالب'),
            actions: [
              if (profile != null) ...[
                IconButton(
                  tooltip: 'تعديل الطالب',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => StudentProfileActions.openEdit(
                    context,
                    state,
                    profile.student,
                  ),
                ),
                IconButton(
                  tooltip: 'حذف نهائي',
                  icon: Icon(
                    Icons.delete_forever_outlined,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => StudentProfileActions.hardDelete(
                    context,
                    profile.student,
                  ),
                ),
              ],
            ],
          ),
          body: state.status == StudentProfileStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : profile == null
              ? Center(child: Text(state.errorMessage ?? 'الطالب غير موجود'))
              : StudentProfileBody(
                  profile: profile,
                  onRefresh: () => StudentProfileActions.refreshAll(
                    context,
                    widget.studentId,
                  ),
                  onTransfer: () => StudentProfileActions.transfer(
                    context,
                    state,
                    profile.student,
                  ),
                  onToggleArchive: () => StudentProfileActions.toggleArchive(
                    context,
                    profile.student,
                  ),
                  onWhatsApp: () =>
                      StudentProfileActions.openWhatsApp(context, profile),
                  onDelete: () => StudentProfileActions.hardDelete(
                    context,
                    profile.student,
                  ),
                ),
        );
      },
    );
  }
}
