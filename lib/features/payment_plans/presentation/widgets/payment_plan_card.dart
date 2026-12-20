import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/payment_plan.dart';

class PaymentPlanCard extends StatelessWidget {
  const PaymentPlanCard({
    required this.plan,
    required this.onEdit,
    required this.onToggleActive,
    required this.onDelete,
    super.key,
  });

  final PaymentPlan plan;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: plan.isActive
                  ? AppColors.primaryLight
                  : AppColors.surfaceMuted,
              child: Icon(
                Icons.payments_outlined,
                color: plan.isActive
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          plan.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: plan.isActive
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                      if (!plan.isActive) ...[
                        const SizedBox(width: 6),
                        const Text(
                          '(موقوفة)',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.darkError,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    plan.daysPerWeek == null
                        ? CurrencyFormatter.format(plan.defaultAmount)
                        : '${CurrencyFormatter.format(plan.defaultAmount)} • ${plan.daysPerWeek} أيام/أسبوع',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (plan.description?.isNotEmpty ?? false) ...[
                    const SizedBox(height: 2),
                    Text(
                      plan.description!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: 'تعديل الباقة',
              icon: const Icon(Icons.edit_outlined),
              onPressed: onEdit,
            ),
            IconButton(
              tooltip: 'حذف الباقة',
              icon: Icon(
                Icons.delete_outline_rounded,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: onDelete,
            ),
            Switch(value: plan.isActive, onChanged: (_) => onToggleActive()),
          ],
        ),
      ),
    );
  }
}
