import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../../core/utils/whatsapp_message_renderer.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../../payments/presentation/cubit/family_payments_cubit.dart';
import '../../domain/entities/family_with_members.dart';

void sendFamilyWhatsApp(BuildContext context, FamilyWithMembers item) {
  final pay = context.read<FamilyPaymentsCubit>().state;
  final bills = [
    for (final b in pay.bills)
      (name: b.studentName, remaining: b.payment.remainingAmount),
  ];
  WhatsAppActionHelper.showTemplatePickerAndSend(
    context: context,
    phone: item.family.parentPhone,
    studentName: item.members.map((m) => m.studentName).join('، '),
    remainingAmount: pay.totalRemaining,
    monthYear: pay.monthYear.isEmpty ? null : pay.monthYear,
    siblingsSummary: WhatsAppMessageRenderer.buildSiblingsSummary(bills),
    types: const [
      WhatsAppTemplateType.monthlySummaryFamily,
      WhatsAppTemplateType.paymentReminder,
      WhatsAppTemplateType.absenceNotice,
    ],
  );
}
