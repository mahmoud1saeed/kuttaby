import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';

class MonthSelectorBar extends StatelessWidget {
  const MonthSelectorBar({
    required this.monthYear,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  final String monthYear;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final canGoNext = monthYear.compareTo(MonthYearHelper.current()) < 0;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'الشهر السابق',
                icon: Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
                onPressed: onPrevious,
              ),
              Text(
                MonthYearHelper.labelAr(monthYear),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
              IconButton(
                tooltip: 'الشهر التالي',
                icon: Icon(
                  Icons.chevron_left_rounded,
                  color: canGoNext
                      ? scheme.onSurfaceVariant
                      : scheme.onSurfaceVariant.withValues(alpha: 0.35),
                ),
                onPressed: canGoNext ? onNext : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
