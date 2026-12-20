import 'package:flutter/material.dart';

import '../../domain/entities/family.dart';

abstract final class FamilyDetailDialogs {
  static Future<bool> confirmUnlink(
    BuildContext context,
    String studentName,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('فك ربط الطالب'),
        content: Text('هل تريد إزالة "$studentName" من هذه العائلة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('فك الربط'),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  static Future<bool> confirmDeleteFamily(
    BuildContext context,
    Family family,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف العائلة'),
        content: Text(
          'هل تريد حذف عائلة "${family.parentName}"؟ '
          'سيتم فك ربط الأبناء فقط مع الحفاظ على بياناتهم وسجلاتهم المالية كاملة.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('حذف العائلة'),
          ),
        ],
      ),
    );
    return confirmed == true;
  }
}
