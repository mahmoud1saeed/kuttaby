import 'package:flutter/material.dart';

class DashboardSummaryRow extends StatelessWidget {
  const DashboardSummaryRow({
    required this.activeStudentsCount,
    required this.familiesCount,
    required this.schedulesCount,
    super.key,
  });

  final int activeStudentsCount;
  final int familiesCount;
  final int schedulesCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text =
        '$activeStudentsCount طالب • $familiesCount عائلات • $schedulesCount مواعيد';
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Center(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
