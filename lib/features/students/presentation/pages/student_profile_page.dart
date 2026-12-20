import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../attendance/presentation/cubit/student_attendance_cubit.dart';
import '../../../attendance/presentation/cubit/student_attendance_state.dart';
import '../../../payments/presentation/cubit/student_payments_cubit.dart';
import '../../../payments/presentation/cubit/student_payments_state.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_profile.dart';
import '../cubit/student_profile_cubit.dart';
import '../cubit/student_profile_state.dart';
import '../widgets/student_profile_body.dart';
import '../widgets/student_profile_dialogs.dart';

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
    if (!mounted) return;
    final paymentsCubit = context.read<StudentPaymentsCubit>();
    if (paymentsCubit.state.status == StudentPaymentsStatus.initial) {
      paymentsCubit.loadStudentPayments(widget.studentId);
    }
    final attendanceCubit = context.read<StudentAttendanceCubit>();
    if (attendanceCubit.state.status == StudentAttendanceStatus.initial) {
      attendanceCubit.loadMonth(studentId: widget.studentId);
    }
  }

  Future<void> _refreshAll() async {
    final month = context.read<StudentAttendanceCubit>().state.monthYear;
    await Future.wait([
      context.read<StudentProfileCubit>().loadProfile(widget.studentId),
      context.read<StudentPaymentsCubit>().loadStudentPayments(
        widget.studentId,
      ),
      context.read<StudentAttendanceCubit>().loadMonth(
        studentId: widget.studentId,
        monthYear: month.isEmpty ? null : month,
      ),
    ]);
  }

  Future<void> _openEdit(StudentProfileState state, Student student) =>
      StudentProfileDialogs.showEditSheet(
        context: context,
        student: student,
        schedules: state.schedules,
        families: state.families,
        plans: state.plans,
        onUpdate: (updated) async {
          final err = await context.read<StudentProfileCubit>().updateStudent(
            updated,
          );
          if (err == null && mounted) {
            await context.read<StudentPaymentsCubit>().loadStudentPayments(
              student.id,
            );
          }
          return err;
        },
      );

  Future<void> _transfer(StudentProfileState state, Student student) async {
    final result = await StudentProfileDialogs.showTransferDialog(
      context: context,
      student: student,
      schedules: state.schedules,
    );
    if (result != null && mounted) {
      await context.read<StudentProfileCubit>().transferSchedule(
        studentId: student.id,
        newScheduleId: result.$1,
      );
    }
  }

  Future<void> _toggleArchive(Student student) async {
    final confirmed = await StudentProfileDialogs.confirmArchiveToggle(
      context: context,
      student: student,
    );
    if (confirmed && mounted) {
      final err = await context.read<StudentProfileCubit>().toggleArchive(
        student,
      );
      if (err == null && mounted) {
        await context.read<StudentPaymentsCubit>().loadStudentPayments(
          student.id,
        );
      }
    }
  }

  Future<void> _openWhatsApp(StudentProfile profile) async {
    final phone = (profile.student.phone?.trim().isNotEmpty ?? false)
        ? profile.student.phone
        : profile.family?.parentPhone;
    final payments = context.read<StudentPaymentsCubit>().state.payments;
    final current = payments.where((p) => p.hasArrears).toList();
    await WhatsAppActionHelper.showTemplatePickerAndSend(
      context: context,
      phone: phone,
      studentName: profile.student.name,
      remainingAmount: current.isEmpty ? 0.0 : current.first.remainingAmount,
      monthYear: current.isEmpty ? null : current.first.monthYear,
    );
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
              if (profile != null)
                IconButton(
                  tooltip: 'تعديل الطالب',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _openEdit(state, profile.student),
                ),
            ],
          ),
          body: state.status == StudentProfileStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : profile == null
              ? Center(child: Text(state.errorMessage ?? 'الطالب غير موجود'))
              : StudentProfileBody(
                  profile: profile,
                  onRefresh: _refreshAll,
                  onTransfer: () => _transfer(state, profile.student),
                  onToggleArchive: () => _toggleArchive(profile.student),
                  onWhatsApp: () => _openWhatsApp(profile),
                ),
        );
      },
    );
  }
}
