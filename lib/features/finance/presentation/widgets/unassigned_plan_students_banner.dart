import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../students/domain/entities/student.dart';

class UnassignedPlanStudentsBanner extends StatelessWidget {
  const UnassignedPlanStudentsBanner({required this.students, super.key});

  final List<Student> students;

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'طلاب بدون باقة (${students.length})',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in students)
                    ActionChip(
                      backgroundColor: scheme.surfaceContainerHigh,
                      side: BorderSide.none,
                      label: Text(
                        s.name,
                        style: TextStyle(color: scheme.onSurface),
                      ),
                      avatar: Icon(
                        Icons.edit_outlined,
                        size: 15,
                        color: scheme.primary,
                      ),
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
