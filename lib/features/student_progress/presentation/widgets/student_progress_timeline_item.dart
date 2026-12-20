import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/student_progress.dart';

class StudentProgressTimelineItem extends StatelessWidget {
  const StudentProgressTimelineItem({
    required this.entry,
    required this.isLast,
    super.key,
  });

  final StudentProgress entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final badges = <(String, String)>[
      if (entry.memorizationLevel != null) ('الحفظ', entry.memorizationLevel!),
      if (entry.tajweedLevel != null) ('التجويد', entry.tajweedLevel!),
      if (entry.readingLevel != null) ('القراءة', entry.readingLevel!),
      if (entry.behaviorLevel != null) ('السلوك', entry.behaviorLevel!),
    ];

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, color: AppColors.outline)),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.date,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                      if (badges.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final (label, value) in badges)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '$label: $value',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                          ],
                        ),
                      ],
                      if (entry.strengths != null) ...[
                        const SizedBox(height: 8),
                        Text('نقاط القوة: ${entry.strengths}'),
                      ],
                      if (entry.improvementAreas != null) ...[
                        const SizedBox(height: 4),
                        Text('يحتاج تحسين: ${entry.improvementAreas}'),
                      ],
                      if (entry.notes != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          entry.notes!,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
