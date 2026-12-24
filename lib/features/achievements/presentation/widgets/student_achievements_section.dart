import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/student_achievement.dart';
import '../cubit/student_achievements_cubit.dart';
import '../cubit/student_achievements_state.dart';
import 'achievement_form_sheet.dart';
import 'student_achievement_card.dart';

class StudentAchievementsSection extends StatelessWidget {
  const StudentAchievementsSection({required this.studentId, super.key});

  final int studentId;

  Future<void> _openForm(
    BuildContext context, [
    StudentAchievement? existing,
  ]) async {
    final cubit = context.read<StudentAchievementsCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AchievementFormSheet(
        initialAchievement: existing,
        onSubmit: ({required type, required achievedDate, riwayah, notes}) {
          if (existing == null) {
            return cubit.addAchievement(
              studentId: studentId,
              type: type,
              achievedDate: achievedDate,
              riwayah: riwayah,
              notes: notes,
            );
          }
          return cubit.updateAchievement(
            StudentAchievement(
              id: existing.id,
              studentId: existing.studentId,
              type: type,
              achievedDate: achievedDate,
              riwayah: riwayah,
              notes: notes,
              createdAt: existing.createdAt,
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    StudentAchievement item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الإنجاز'),
        content: const Text('هل تريد حذف هذا السجل نهائيًا؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<StudentAchievementsCubit>().deleteAchievement(
        studentId: studentId,
        achievementId: item.id,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'الختمات والإجازات',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => _openForm(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة'),
              ),
            ],
          ),
          BlocBuilder<StudentAchievementsCubit, StudentAchievementsState>(
            builder: (context, state) {
              if (state.status == StudentAchievementsStatus.loading) {
                return const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (state.status == StudentAchievementsStatus.error) {
                return Text(state.errorMessage ?? 'تعذر تحميل الإنجازات');
              }
              if (state.achievements.isEmpty) {
                return Text(
                  'لا توجد إنجازات مسجلة',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                );
              }
              return Column(
                children: state.achievements
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: StudentAchievementCard(
                          achievement: item,
                          onEdit: () => _openForm(context, item),
                          onDelete: () => _confirmDelete(context, item),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
