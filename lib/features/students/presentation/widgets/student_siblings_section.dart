import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../families/domain/entities/family.dart';
import '../../domain/entities/student.dart';

class StudentSiblingsSection extends StatelessWidget {
  const StudentSiblingsSection({
    required this.family,
    required this.siblings,
    required this.onFamilyTap,
    required this.onSiblingTap,
    super.key,
  });

  final Family? family;
  final List<Student> siblings;
  final VoidCallback onFamilyTap;
  final ValueChanged<Student> onSiblingTap;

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
                'العائلة والإخوات',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              if (family != null)
                TextButton.icon(
                  onPressed: onFamilyTap,
                  icon: const Icon(Icons.family_restroom_rounded, size: 18),
                  label: Text(family!.parentName),
                ),
            ],
          ),
          const SizedBox(height: 6),
          if (family == null)
            Text(
              'الطالب غير مرتبط بعائلة بعد.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else if (siblings.isEmpty)
            Text(
              'لا يوجد إخوات آخرون مسجلون في هذه العائلة.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: siblings
                  .map(
                    (sibling) => ActionChip(
                      avatar: const Icon(
                        Icons.person_outline,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      label: Text(
                        sibling.isActive
                            ? sibling.name
                            : '${sibling.name} (مؤرشف)',
                      ),
                      onPressed: () => onSiblingTap(sibling),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}
