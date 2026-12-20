import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../student_notes/presentation/widgets/student_notes_section.dart';
import '../../domain/entities/student.dart';
import '../cubit/student_profile_cubit.dart';
import '../cubit/student_profile_state.dart';
import '../widgets/student_form_sheet.dart';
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
  ) async {
    final cubit = context.read<StudentProfileCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentFormSheet(
        initialStudent: student,
        schedules: state.schedules,
        families: state.families,
        onSubmit:
            ({
              required name,
              required scheduleId,
              phone,
              familyId,
              required feeType,
              customAmount,
              notes,
            }) => cubit.updateStudent(
              student.copyWith(
                name: name,
                scheduleId: scheduleId,
                phone: phone,
                familyId: familyId,
                clearFamilyId: familyId == null,
                feeType: feeType,
                customAmount: customAmount,
                notes: notes,
              ),
            ),
      ),
    );
  }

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
                    StudentNotesSection(studentId: profile.student.id),
                  ],
                ),
        );
      },
    );
  }
}
