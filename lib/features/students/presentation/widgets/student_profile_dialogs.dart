import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student.dart';
import 'student_form_sheet.dart';
import 'transfer_schedule_dialog.dart';

abstract final class StudentProfileDialogs {
  static Future<void> showEditSheet({
    required BuildContext context,
    required Student student,
    required List<Schedule> schedules,
    required List<FamilyWithMembers> families,
    required List<PaymentPlan> plans,
    required Future<String?> Function(Student) onUpdate,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentFormSheet(
        initialStudent: student,
        schedules: schedules,
        families: families,
        plans: plans,
        onSubmit:
            ({
              required name,
              scheduleId,
              phone,
              familyId,
              planId,
              required feeType,
              customAmount,
              discountType,
              discountValue,
              notes,
              createdAt,
            }) => onUpdate(
              student.copyWith(
                name: name,
                scheduleId: scheduleId,
                clearScheduleId: scheduleId == null,
                phone: phone,
                familyId: familyId,
                clearFamilyId: familyId == null,
                planId: planId,
                clearPlanId: planId == null,
                feeType: feeType,
                customAmount: customAmount,
                discountType: discountType,
                discountValue: discountValue,
                clearDiscount: discountType == null,
                notes: notes,
                createdAt: createdAt,
              ),
            ),
      ),
    );
  }

  static Future<(int?,)?> showTransferDialog({
    required BuildContext context,
    required Student student,
    required List<Schedule> schedules,
  }) => showDialog<(int?,)>(
    context: context,
    builder: (_) => TransferScheduleDialog(
      currentScheduleId: student.scheduleId,
      schedules: schedules,
    ),
  );

  static Future<bool> confirmArchiveToggle({
    required BuildContext context,
    required Student student,
  }) async {
    final action = student.isActive ? 'أرشفة' : 'استعادة';
    final msg = student.isActive
        ? 'سيتم أرشفة "${student.name}" دون حذف أي سجلات تاريخية.'
        : 'هل تريد إعادة تفعيل "${student.name}"؟';
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('$action الطالب'),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return result == true;
  }

  static Future<bool> confirmHardDelete({
    required BuildContext context,
    required Student student,
  }) async {
    final cs = Theme.of(context).colorScheme;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الطالب نهائيًا'),
        content: Text(
          'سيتم حذف "${student.name}" وجميع مدفوعاته وحضوره وملاحظاته وتقييماته وإنجازاته نهائيًا دون إمكانية التراجع.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('حذف نهائي'),
          ),
        ],
      ),
    );
    return result == true;
  }
}
