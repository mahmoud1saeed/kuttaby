import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'الشهر السابق',
                icon: const Icon(Icons.chevron_right_rounded),
                onPressed: onPrevious,
              ),
              Text(
                MonthYearHelper.labelAr(monthYear),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              IconButton(
                tooltip: 'الشهر التالي',
                icon: const Icon(Icons.chevron_left_rounded),
                onPressed: canGoNext ? onNext : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
