import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/family.dart';

class FamilyInfoCard extends StatelessWidget {
  const FamilyInfoCard({required this.family, super.key});

  final Family family;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              family.parentPhone,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (family.alternativePhone?.isNotEmpty ?? false)
              Text(
                'هاتف بديل: ${family.alternativePhone}',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            if (family.relationship?.isNotEmpty ?? false)
              Text('صلة القرابة: ${family.relationship}'),
            if (family.notes?.isNotEmpty ?? false) ...[
              const SizedBox(height: 8),
              Text(family.notes!),
            ],
          ],
        ),
      ),
    );
  }
}
