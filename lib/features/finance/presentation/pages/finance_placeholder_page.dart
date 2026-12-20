import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class FinancePlaceholderPage extends StatelessWidget {
  const FinancePlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الحسابات')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 56,
                color: AppColors.primary,
              ),
              SizedBox(height: 16),
              Text(
                'النظام المالي والاشتراكات والمصروفات',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 8),
              Text(
                'سيتم تفعيل هذه الشاشة في المرحلة الثانية (M2).',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
