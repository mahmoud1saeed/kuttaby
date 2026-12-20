import 'package:flutter/material.dart';

import '../../features/settings/domain/usecases/get_app_settings_usecase.dart';
import '../di/injection_container.dart';
import 'month_year_helper.dart';
import 'whatsapp_launcher.dart';
import 'whatsapp_message_renderer.dart';
import 'whatsapp_templates.dart';

abstract final class WhatsAppActionHelper {
  static Future<void> sendTemplatedMessage({
    required BuildContext context,
    required String? phone,
    required WhatsAppTemplateType templateType,
    String studentName = '',
    double? remainingAmount,
    String? monthYear,
    String siblingsSummary = '',
  }) async {
    final settingsResult = await sl<GetAppSettingsUseCase>()();
    final settings = settingsResult.dataOrNull;
    final kuttabName = settings?.kuttabName ?? 'كُتّابي';
    final template = (settings?.whatsappTemplates ?? const WhatsAppTemplates())
        .byType(templateType);
    final month = MonthYearHelper.labelAr(
      monthYear ?? MonthYearHelper.current(),
    );

    final message = WhatsAppMessageRenderer.render(
      template: template,
      studentName: studentName,
      remainingAmount: remainingAmount,
      kuttabName: kuttabName,
      month: month,
      siblingsSummary: siblingsSummary,
    );

    final result = await WhatsAppLauncher.openChat(
      phone: phone,
      message: message,
    );
    if (!result.launched && context.mounted && result.errorMessage != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.errorMessage!)));
    }
  }

  static Future<void> showTemplatePickerAndSend({
    required BuildContext context,
    required String? phone,
    required String studentName,
    double remainingAmount = 0,
    String? monthYear,
    String siblingsSummary = '',
    List<WhatsAppTemplateType>? types,
  }) async {
    final options =
        types ??
        const [
          WhatsAppTemplateType.paymentReminder,
          WhatsAppTemplateType.absenceNotice,
          WhatsAppTemplateType.monthlySummarySingle,
        ];
    final selected = await showModalBottomSheet<WhatsAppTemplateType>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                'إرسال رسالة واتساب',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            for (final type in options)
              ListTile(
                leading: const Icon(Icons.chat_outlined),
                title: Text(type.labelAr),
                onTap: () => Navigator.of(ctx).pop(type),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (selected == null || !context.mounted) return;
    await sendTemplatedMessage(
      context: context,
      phone: phone,
      templateType: selected,
      studentName: studentName,
      remainingAmount: remainingAmount,
      monthYear: monthYear,
      siblingsSummary: siblingsSummary,
    );
  }
}
