import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../achievements/presentation/cubit/student_achievements_cubit.dart';
import '../../../achievements/presentation/cubit/student_achievements_state.dart';
import '../../../achievements/presentation/widgets/student_achievements_section.dart';
import '../../../attendance/presentation/widgets/student_attendance_section.dart';
import '../../../payments/presentation/widgets/student_payments_section.dart';
import '../../../student_notes/presentation/widgets/student_notes_section.dart';
import '../../../student_progress/presentation/widgets/student_progress_section.dart';
import '../../domain/entities/student_enums.dart';
import '../../domain/entities/student_profile.dart';
import '../widgets/student_profile_header_card.dart';
import '../widgets/student_siblings_section.dart';

class StudentProfileBody extends StatelessWidget {
  const StudentProfileBody({
    required this.profile,
    required this.onTransfer,
    required this.onToggleArchive,
    required this.onWhatsApp,
    required this.onDelete,
    this.onRefresh,
    super.key,
  });

  final StudentProfile profile;
  final VoidCallback onTransfer;
  final VoidCallback onToggleArchive;
  final VoidCallback onWhatsApp;
  final VoidCallback onDelete;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final student = profile.student;
    final list = ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        BlocBuilder<StudentAchievementsCubit, StudentAchievementsState>(
          builder: (context, achievementsState) => StudentProfileHeaderCard(
            profile: profile,
            achievements: achievementsState.achievements,
            onTransfer: onTransfer,
            onToggleArchive: onToggleArchive,
            onWhatsApp: onWhatsApp,
          ),
        ),
        const SizedBox(height: 20),
        StudentAchievementsSection(studentId: student.id),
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
          key: ValueKey('student_payments_${student.id}'),
          studentId: student.id,
          studentName: student.name,
          isPermanentExempt: student.feeType == FeeType.exempt,
        ),
        const SizedBox(height: 20),
        StudentProgressSection(studentId: student.id),
        const SizedBox(height: 20),
        StudentAttendanceSection(
          key: ValueKey('student_attendance_${student.id}'),
          studentId: student.id,
        ),
        const SizedBox(height: 20),
        StudentNotesSection(studentId: student.id),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
            side: BorderSide(color: Theme.of(context).colorScheme.error),
          ),
          onPressed: onDelete,
          icon: const Icon(Icons.delete_forever_outlined),
          label: const Text('حذف نهائي'),
        ),
        const SizedBox(height: 16),
      ],
    );
    return onRefresh == null
        ? list
        : RefreshIndicator(onRefresh: onRefresh!, child: list);
  }
}
