import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../attendance/presentation/cubit/student_attendance_cubit.dart';
import '../../../payments/presentation/cubit/student_payments_cubit.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_profile.dart';
import '../cubit/student_profile_cubit.dart';
import '../cubit/student_profile_state.dart';
import 'student_profile_dialogs.dart';

abstract final class StudentProfileActions {
  static Future<void> refreshAll(BuildContext context, int studentId) async {
    final month = context.read<StudentAttendanceCubit>().state.monthYear;
    await Future.wait([
      context.read<StudentProfileCubit>().loadProfile(studentId),
      context.read<StudentPaymentsCubit>().loadStudentPayments(studentId),
      context.read<StudentAttendanceCubit>().loadMonth(
        studentId: studentId,
        monthYear: month.isEmpty ? null : month,
      ),
    ]);
  }

  static Future<void> openEdit(
    BuildContext context,
    StudentProfileState state,
    Student student,
  ) => StudentProfileDialogs.showEditSheet(
    context: context,
    student: student,
    schedules: state.schedules,
    families: state.families,
    plans: state.plans,
    onUpdate: (updated) async {
      final err = await context.read<StudentProfileCubit>().updateStudent(
        updated,
      );
      if (err == null && context.mounted) {
        await context.read<StudentPaymentsCubit>().loadStudentPayments(
          student.id,
        );
      }
      return err;
    },
  );

  static Future<void> transfer(
    BuildContext context,
    StudentProfileState state,
    Student student,
  ) async {
    final result = await StudentProfileDialogs.showTransferDialog(
      context: context,
      student: student,
      schedules: state.schedules,
    );
    if (result != null && context.mounted) {
      await context.read<StudentProfileCubit>().transferSchedule(
        studentId: student.id,
        newScheduleId: result.$1,
      );
    }
  }

  static Future<void> toggleArchive(
    BuildContext context,
    Student student,
  ) async {
    final ok = await StudentProfileDialogs.confirmArchiveToggle(
      context: context,
      student: student,
    );
    if (!ok || !context.mounted) {
      return;
    }
    final err = await context.read<StudentProfileCubit>().toggleArchive(
      student,
    );
    if (err == null && context.mounted) {
      await context.read<StudentPaymentsCubit>().loadStudentPayments(
        student.id,
      );
    }
  }

  static Future<void> hardDelete(BuildContext context, Student student) async {
    final ok = await StudentProfileDialogs.confirmHardDelete(
      context: context,
      student: student,
    );
    if (!ok || !context.mounted) {
      return;
    }
    final err = await context.read<StudentProfileCubit>().deleteStudent(
      student.id,
    );
    if (!context.mounted) {
      return;
    }
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    context.pop(true);
  }

  static Future<void> openWhatsApp(
    BuildContext context,
    StudentProfile profile,
  ) async {
    final phone = (profile.student.phone?.trim().isNotEmpty ?? false)
        ? profile.student.phone
        : profile.family?.parentPhone;
    final current = context
        .read<StudentPaymentsCubit>()
        .state
        .payments
        .where((p) => p.hasArrears)
        .toList();
    await WhatsAppActionHelper.showTemplatePickerAndSend(
      context: context,
      phone: phone,
      studentName: profile.student.name,
      remainingAmount: current.isEmpty ? 0.0 : current.first.remainingAmount,
      monthYear: current.isEmpty ? null : current.first.monthYear,
    );
  }
}
