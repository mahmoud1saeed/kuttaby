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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'الختمات والإجازات',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _openForm(context),
              icon: const Icon(Icons.workspace_premium_outlined, size: 18),
              label: const Text('إضافة إنجاز'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        BlocBuilder<StudentAchievementsCubit, StudentAchievementsState>(
          builder: (context, state) {
            if (state.status == StudentAchievementsStatus.loading) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (state.status == StudentAchievementsStatus.error) {
              return Text(state.errorMessage ?? 'تعذر تحميل الإنجازات');
            }
            if (state.achievements.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('لا توجد ختمات أو إجازات مسجلة لهذا الطالب.'),
                ),
              );
            }
            return Column(
              children: state.achievements
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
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
    );
  }
}
