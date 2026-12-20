import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/update/update_check_tile.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';
import '../widgets/absence_threshold_dialog.dart';
import '../widgets/backup_confirm_dialogs.dart';
import '../widgets/edit_kuttab_name_dialog.dart';
import '../widgets/evaluation_levels_dialog.dart';
import '../widgets/kuttab_info_tile.dart';
import '../widgets/settings_nav_card.dart';
import '../widgets/theme_mode_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _run(
    BuildContext context,
    Future<String?> Function(SettingsCubit cubit) action,
  ) async {
    final error = await action(context.read<SettingsCubit>());
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _openAndReload(BuildContext context, String routeName) async {
    await context.pushNamed(routeName);
    if (context.mounted) {
      await context.read<SettingsCubit>().loadSettings();
    }
  }

  Future<void> _editName(BuildContext context, String currentName) async {
    final next = await showDialog<String>(
      context: context,
      builder: (_) => EditKuttabNameDialog(initialName: currentName),
    );
    if (next != null && context.mounted) {
      await _run(context, (c) => c.updateKuttabName(next));
    }
  }

  Future<void> _editLevels(BuildContext context, List<String> current) async {
    final next = await showDialog<List<String>>(
      context: context,
      builder: (_) => EvaluationLevelsDialog(initialLevels: current),
    );
    if (next != null && context.mounted) {
      await _run(context, (c) => c.updateEvaluationLevels(next));
    }
  }

  Future<void> _editThreshold(BuildContext context, int current) async {
    final next = await showDialog<int>(
      context: context,
      builder: (_) => AbsenceThresholdDialog(initialThreshold: current),
    );
    if (next != null && context.mounted) {
      await _run(context, (c) => c.updateAbsenceAlertThreshold(next));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          final s = state.settings;
          final backupSubtitle = s.lastBackupAt == null
              ? 'Google Drive ونسخ محلي'
              : 'آخر نسخة: ${BackupConfirmDialogs.formatTimestamp(s.lastBackupAt!)}';
          final items = <Widget>[
            KuttabInfoTile(
              kuttabName: s.kuttabName,
              onEdit: () => _editName(context, s.kuttabName),
            ),
            ThemeModeCard(
              selectedMode: s.themeMode,
              onChanged: (mode) =>
                  _run(context, (c) => c.updateThemeMode(mode)),
            ),
            SettingsNavCard(
              icon: Icons.schedule_rounded,
              title: 'إدارة المواعيد والحلقات',
              subtitle: 'إضافة وتعديل وإيقاف المواعيد',
              onTap: () => context.pushNamed(AppRoutes.schedulesName),
            ),
            SettingsNavCard(
              icon: Icons.payments_outlined,
              title: 'باقات الاشتراك',
              subtitle: 'إضافة وتعديل وإيقاف باقات الرسوم',
              onTap: () => context.pushNamed(AppRoutes.paymentPlansName),
            ),
            SettingsNavCard(
              icon: Icons.workspace_premium_outlined,
              title: 'الخاتمون والمجازون',
              subtitle: 'عرض الختمات والإجازات وتصفيتها حسب الرواية',
              onTap: () =>
                  context.pushNamed(AppRoutes.distinguishedStudentsName),
            ),
            SettingsNavCard(
              icon: Icons.star_outline_rounded,
              title: 'مستويات التقييم',
              subtitle: s.evaluationLevels.join('، '),
              onTap: () => _editLevels(context, s.evaluationLevels),
            ),
            SettingsNavCard(
              icon: Icons.notifications_active_outlined,
              title: 'تنبيه الغياب المتتالي',
              subtitle: 'التنبيه بعد ${s.absenceAlertThreshold} حصص متتالية',
              onTap: () => _editThreshold(context, s.absenceAlertThreshold),
            ),
            SettingsNavCard(
              icon: Icons.chat_outlined,
              title: 'قوالب رسائل واتساب',
              subtitle: 'تخصيص رسائل الغياب والتذكير والملخص',
              onTap: () =>
                  _openAndReload(context, AppRoutes.whatsappTemplatesName),
            ),
            SettingsNavCard(
              icon: Icons.cloud_upload_outlined,
              title: 'النسخ الاحتياطي والاستعادة',
              subtitle: backupSubtitle,
              onTap: () =>
                  _openAndReload(context, AppRoutes.backupSettingsName),
            ),
            const UpdateCheckTile(),
          ];
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, i) => items[i],
          );
        },
      ),
    );
  }
}
