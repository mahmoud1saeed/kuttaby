import 'package:flutter/material.dart';

import '../../domain/entities/schedule.dart';

abstract final class ScheduleDialogs {
  static Future<bool> confirmToggle(
    BuildContext context,
    Schedule schedule,
  ) async {
    final action = schedule.isActive ? 'إيقاف' : 'تفعيل';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('$action الموعد'),
        content: Text(
          schedule.isActive
              ? 'سيتم إيقاف "${schedule.name}" دون حذف أي سجلات تاريخية.'
              : 'هل تريد إعادة تفعيل "${schedule.name}"؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  static Future<bool> confirmDelete(
    BuildContext context,
    Schedule schedule,
  ) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الموعد نهائيًا'),
        content: Text(
          'سيتم حذف "${schedule.name}" وحذف جلساته وسجلات حضوره، مع فك ارتباط الطلاب به دون حذفهم.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    return confirmed == true;
  }
}
