import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../payments/domain/entities/month_finance_overview.dart';

class DashboardFinanceCard extends StatelessWidget {
  const DashboardFinanceCard({
    required this.overview,
    required this.onTap,
    super.key,
  });

  final MonthFinanceOverview overview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ملخص شهر ${MonthYearHelper.labelAr(overview.monthYear)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _col(
                    'المحصّل',
                    CurrencyFormatter.format(overview.totalCollected),
                    AppColors.success,
                  ),
                  _col(
                    'المتبقي',
                    CurrencyFormatter.format(overview.totalRemaining),
                    AppColors.error,
                  ),
                  _col(
                    'الصافي',
                    CurrencyFormatter.format(overview.netIncome),
                    overview.netIncome >= 0
                        ? AppColors.primary
                        : AppColors.error,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _col(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}
