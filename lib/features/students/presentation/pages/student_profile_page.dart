import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../payments/presentation/cubit/student_payments_cubit.dart';
import '../../../payments/presentation/widgets/student_payments_section.dart';
import '../../../student_notes/presentation/widgets/student_notes_section.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import '../../domain/entities/student_profile.dart';
import '../cubit/student_profile_cubit.dart';
import '../cubit/student_profile_state.dart';
import '../widgets/student_profile_dialogs.dart';
import '../widgets/student_profile_header_card.dart';
import '../widgets/student_siblings_section.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({required this.studentId, super.key});

  final int studentId;

  Future<void> _openEdit(
    BuildContext context,
    StudentProfileState state,
    Student student,
  ) => StudentProfileDialogs.showEditSheet(
    context: context,
    student: student,
    schedules: state.schedules,
    families: state.families,
    plans: state.plans,
    onUpdate: context.read<StudentProfileCubit>().updateStudent,
  );

  Future<void> _transfer(
    BuildContext context,
    StudentProfileState state,
    Student student,
  ) async {
    final nextId = await StudentProfileDialogs.showTransferDialog(
      context: context,
      student: student,
      schedules: state.schedules,
    );
    if (nextId != null && context.mounted) {
      await context.read<StudentProfileCubit>().transferSchedule(
        studentId: student.id,
        newScheduleId: nextId,
      );
    }
  }

  Future<void> _toggleArchive(BuildContext context, Student student) async {
    final confirmed = await StudentProfileDialogs.confirmArchiveToggle(
      context: context,
      student: student,
    );
    if (confirmed && context.mounted) {
      await context.read<StudentProfileCubit>().toggleArchive(student);
    }
  }

  Future<void> _openWhatsApp(
    BuildContext context,
    StudentProfile profile,
  ) async {
    final phone = (profile.student.phone?.trim().isNotEmpty ?? false)
        ? profile.student.phone
        : profile.family?.parentPhone;
    final payments = context.read<StudentPaymentsCubit>().state.payments;
    final current = payments.where((p) => p.hasArrears).toList();
    final remaining = current.isEmpty ? 0.0 : current.first.remainingAmount;
    await WhatsAppActionHelper.showTemplatePickerAndSend(
      context: context,
      phone: phone,
      studentName: profile.student.name,
      remainingAmount: remaining,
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
                  onPressed: () => _openEdit(context, state, profile.student),
                ),
            ],
          ),
          body: state.status == StudentProfileStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : profile == null
              ? Center(child: Text(state.errorMessage ?? 'الطالب غير موجود'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    StudentProfileHeaderCard(
                      profile: profile,
                      onTransfer: () =>
                          _transfer(context, state, profile.student),
                      onToggleArchive: () =>
                          _toggleArchive(context, profile.student),
                      onWhatsApp: () => _openWhatsApp(context, profile),
                    ),
                    const SizedBox(height: 20),
                    StudentSiblingsSection(
                      family: profile.family,
                      siblings: profile.siblings,
                      onFamilyTap: () => context.pushNamed(
                        AppRoutes.familyDetailName,
                        pathParameters: {'familyId': '${profile.family!.id}'},
                      ),
                      onSiblingTap: (s) => context.pushNamed(
                        AppRoutes.studentProfileName,
                        pathParameters: {'studentId': '${s.id}'},
                      ),
                    ),
                    const SizedBox(height: 20),
                    StudentPaymentsSection(
                      studentId: profile.student.id,
                      studentName: profile.student.name,
                      isPermanentExempt:
                          profile.student.feeType == FeeType.exempt,
                    ),
                    const SizedBox(height: 20),
                    StudentNotesSection(studentId: profile.student.id),
                  ],
                ),
        );
      },
    );
  }
}
