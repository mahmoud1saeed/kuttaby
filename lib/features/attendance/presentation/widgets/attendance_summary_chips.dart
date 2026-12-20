import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class AttendanceSummaryChips extends StatelessWidget {
  const AttendanceSummaryChips({
    required this.presentCount,
    required this.absentCount,
    required this.excusedCount,
    super.key,
  });

  final int presentCount;
  final int absentCount;
  final int excusedCount;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        _Chip(
          label: 'حاضر: $presentCount',
          bg: AppColors.primaryLight,
          fg: AppColors.primary,
        ),
        _Chip(
          label: 'غائب: $absentCount',
          bg: AppColors.errorLight,
          fg: AppColors.error,
        ),
        _Chip(
          label: 'بعذر: $excusedCount',
          bg: AppColors.secondaryLight,
          fg: AppColors.warning,
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.bg, required this.fg});

  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}
