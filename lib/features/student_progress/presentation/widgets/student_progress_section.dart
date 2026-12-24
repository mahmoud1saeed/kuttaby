import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/student_progress_cubit.dart';
import '../cubit/student_progress_state.dart';
import 'student_progress_form_sheet.dart';
import 'student_progress_timeline_item.dart';

class StudentProgressSection extends StatelessWidget {
  const StudentProgressSection({required this.studentId, super.key});

  final int studentId;

  Future<void> _openForm(BuildContext context, List<String> levels) async {
    final cubit = context.read<StudentProgressCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentProgressFormSheet(
        levels: levels,
        onSubmit: (draft) => cubit.addProgress(
          studentId: studentId,
          date: draft.date,
          memorizationLevel: draft.memorizationLevel,
          tajweedLevel: draft.tajweedLevel,
          readingLevel: draft.readingLevel,
          behaviorLevel: draft.behaviorLevel,
          strengths: draft.strengths,
          improvementAreas: draft.improvementAreas,
          notes: draft.notes,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<StudentProgressCubit, StudentProgressState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'المتابعة التعليمية',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => _openForm(context, state.evaluationLevels),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('إضافة'),
                  ),
                ],
              ),
              if (state.status == StudentProgressStatus.loading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.status == StudentProgressStatus.error)
                Text(state.errorMessage ?? 'تعذر تحميل المتابعة التعليمية')
              else if (state.entries.isEmpty)
                Text(
                  'لا توجد متابعات مسجلة',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < state.entries.length; i++)
                      StudentProgressTimelineItem(
                        entry: state.entries[i],
                        isLast: i == state.entries.length - 1,
                      ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
