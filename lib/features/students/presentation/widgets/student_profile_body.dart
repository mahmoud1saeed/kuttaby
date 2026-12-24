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

class StudentProfileBody extends StatefulWidget {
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
  State<StudentProfileBody> createState() => _StudentProfileBodyState();
}

class _StudentProfileBodyState extends State<StudentProfileBody> {
  static const _tabs = ['التعليم والحضور', 'المدفوعات', 'العائلات والملاحظات'];
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final student = profile.student;
    final theme = Theme.of(context);
    final list = ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        BlocBuilder<StudentAchievementsCubit, StudentAchievementsState>(
          builder: (context, achievementsState) => StudentProfileHeaderCard(
            profile: profile,
            achievements: achievementsState.achievements,
            onTransfer: widget.onTransfer,
            onToggleArchive: widget.onToggleArchive,
            onWhatsApp: widget.onWhatsApp,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color:
                theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24),
          ),
          child: TabBar(
            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
            onTap: (index) => setState(() => _selectedTab = index),
            tabs: [
              for (final label in _tabs)
                Tab(
                  height: 48,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label, maxLines: 1),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: switch (_selectedTab) {
            0 => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StudentAchievementsSection(studentId: student.id),
                const Divider(height: 1),
                StudentProgressSection(studentId: student.id),
                const Divider(height: 1),
                StudentAttendanceSection(
                  key: ValueKey('student_attendance_${student.id}'),
                  studentId: student.id,
                ),
              ],
            ),
            1 => StudentPaymentsSection(
              key: ValueKey('student_payments_${student.id}'),
              studentId: student.id,
              studentName: student.name,
              isPermanentExempt: student.feeType == FeeType.exempt,
            ),
            _ => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StudentNotesSection(studentId: student.id),
                const Divider(height: 1),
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
              ],
            ),
          },
        ),
        const SizedBox(height: 20),
        Center(
          child: TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
            ),
            onPressed: widget.onDelete,
            icon: const Icon(Icons.delete_forever_outlined, size: 18),
            label: const Text('حذف نهائي'),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
    final content = widget.onRefresh == null
        ? list
        : RefreshIndicator(onRefresh: widget.onRefresh!, child: list);
    return DefaultTabController(length: 3, child: content);
  }
}
