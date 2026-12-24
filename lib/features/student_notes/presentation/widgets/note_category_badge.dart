import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/note_category.dart';

class NoteCategoryBadge extends StatelessWidget {
  const NoteCategoryBadge({required this.category, super.key});

  final NoteCategory category;

  (Color bg, Color fg) _colors(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      return switch (category) {
        NoteCategory.educational => (
          AppColors.darkPrimaryContainer,
          AppColors.darkPrimary,
        ),
        NoteCategory.behavior => (
          AppColors.darkWarningContainer,
          AppColors.darkWarning,
        ),
        NoteCategory.parentContact => (
          const Color(0xFF1A2A38),
          const Color(0xFF7CB8F5),
        ),
        NoteCategory.admin || NoteCategory.general => (
          AppColors.darkSurfaceMuted,
          AppColors.darkTextSecondary,
        ),
      };
    }
    return switch (category) {
      NoteCategory.educational => (AppColors.primaryLight, AppColors.primary),
      NoteCategory.behavior => (AppColors.secondaryLight, AppColors.secondary),
      NoteCategory.parentContact => (
        const Color(0xFFE5EDF9),
        const Color(0xFF1E4E8C),
      ),
      NoteCategory.admin ||
      NoteCategory.general => (AppColors.surfaceMuted, AppColors.textSecondary),
    };
  }

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colors(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category.labelAr,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}
