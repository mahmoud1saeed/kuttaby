import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/backup/backup_entry.dart';

abstract final class BackupConfirmDialogs {
  static String formatTimestamp(DateTime dateTime) {
    return DateFormat('yyyy/MM/dd - hh:mm a', 'ar').format(dateTime.toLocal());
  }

  static Future<bool> confirmRestore(
    BuildContext context, {
    required String sourceLabel,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد الاستعادة'),
        content: Text(
          'سيتم استبدال جميع البيانات الحالية بالنسخة من ($sourceLabel). '
          'لا يمكن التراجع عن هذه العملية. هل تريد المتابعة؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('استعادة الآن'),
          ),
        ],
      ),
    );
    return result == true;
  }

  static Future<bool> promptAutoRestore(
    BuildContext context,
    BackupEntry candidate,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تم العثور على نسخة احتياطية'),
        content: Text(
          'قاعدة البيانات الحالية فارغة، ويوجد نسخ احتياطي محفوظ بتاريخ:\n'
          '${formatTimestamp(candidate.createdAt)}\n\n'
          'هل ترغب في استعادة بياناتك الآن؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('لاحقاً'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('استعادة البيانات'),
          ),
        ],
      ),
    );
    return result == true;
  }
}
