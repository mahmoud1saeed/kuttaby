import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/note_category.dart';

class NoteCategoryBadge extends StatelessWidget {
  const NoteCategoryBadge({required this.category, super.key});

  final NoteCategory category;

  Color get _bgColor => switch (category) {
    NoteCategory.educational => AppColors.primaryLight,
    NoteCategory.behavior => AppColors.secondaryLight,
    NoteCategory.parentContact => const Color(0xFFE5EDF9),
    NoteCategory.admin => AppColors.surfaceMuted,
    NoteCategory.general => AppColors.surfaceMuted,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category.labelAr,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
