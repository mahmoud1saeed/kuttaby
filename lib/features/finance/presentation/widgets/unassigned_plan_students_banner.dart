import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../students/domain/entities/student.dart';

class UnassignedPlanStudentsBanner extends StatelessWidget {
  const UnassignedPlanStudentsBanner({required this.students, super.key});

  final List<Student> students;

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Card(
        color: scheme.secondaryContainer.withValues(alpha: 0.45),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: AppColors.warning,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'طلاب بدون باقة (${students.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final s in students)
                    ActionChip(
                      label: Text(s.name),
                      avatar: const Icon(Icons.edit_outlined, size: 15),
                      onPressed: () => context.pushNamed(
                        AppRoutes.studentProfileName,
                        pathParameters: {'studentId': '${s.id}'},
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
