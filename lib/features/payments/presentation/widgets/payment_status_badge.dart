import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/payment_status.dart';

class PaymentStatusBadge extends StatelessWidget {
  const PaymentStatusBadge({required this.status, super.key});

  final PaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (bg, fg) = isDark
        ? switch (status) {
            PaymentStatus.full => (
              AppColors.darkSuccessContainer,
              AppColors.darkSuccess,
            ),
            PaymentStatus.partial => (
              AppColors.darkWarningContainer,
              AppColors.darkWarning,
            ),
            PaymentStatus.unpaid => (
              AppColors.darkUnpaidBadgeBg,
              AppColors.darkUnpaidBadgeFg,
            ),
            PaymentStatus.exempt => (
              AppColors.darkSurfaceMuted,
              AppColors.darkTextSecondary,
            ),
          }
        : switch (status) {
            PaymentStatus.full => (const Color(0xFFDDF3E7), AppColors.success),
            PaymentStatus.partial => (
              AppColors.secondaryLight,
              AppColors.warning,
            ),
            PaymentStatus.unpaid => (AppColors.errorLight, AppColors.error),
            PaymentStatus.exempt => (
              AppColors.surfaceMuted,
              AppColors.textSecondary,
            ),
          };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.labelAr,
        style: TextStyle(
          color: fg,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
