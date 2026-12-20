import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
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

  Future<void> _showResultError(BuildContext context, String? error) async {
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  Future<void> _editName(BuildContext context, String currentName) async {
    final nextName = await showDialog<String>(
      context: context,
      builder: (_) => EditKuttabNameDialog(initialName: currentName),
    );
    if (nextName == null || !context.mounted) return;
    final error = await context.read<SettingsCubit>().updateKuttabName(
      nextName,
    );
    if (context.mounted) await _showResultError(context, error);
  }

  Future<void> _editLevels(BuildContext context, List<String> current) async {
    final next = await showDialog<List<String>>(
      context: context,
      builder: (_) => EvaluationLevelsDialog(initialLevels: current),
    );
    if (next == null || !context.mounted) return;
    final error = await context.read<SettingsCubit>().updateEvaluationLevels(
      next,
    );
    if (context.mounted) await _showResultError(context, error);
  }

  Future<void> _editThreshold(BuildContext context, int current) async {
    final next = await showDialog<int>(
      context: context,
      builder: (_) => AbsenceThresholdDialog(initialThreshold: current),
    );
    if (next == null || !context.mounted) return;
    final error = await context
        .read<SettingsCubit>()
        .updateAbsenceAlertThreshold(next);
    if (context.mounted) await _showResultError(context, error);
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
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              KuttabInfoTile(
                kuttabName: s.kuttabName,
                onEdit: () => _editName(context, s.kuttabName),
              ),
              const SizedBox(height: 12),
              ThemeModeCard(
                selectedMode: s.themeMode,
                onChanged: (mode) async {
                  final error = await context
                      .read<SettingsCubit>()
                      .updateThemeMode(mode);
                  if (context.mounted) await _showResultError(context, error);
                },
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.schedule_rounded,
                title: 'إدارة المواعيد والحلقات',
                subtitle: 'إضافة وتعديل وإيقاف المواعيد',
                onTap: () => context.pushNamed(AppRoutes.schedulesName),
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.payments_outlined,
                title: 'باقات الاشتراك',
                subtitle: 'إضافة وتعديل وإيقاف باقات الرسوم',
                onTap: () => context.pushNamed(AppRoutes.paymentPlansName),
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.workspace_premium_outlined,
                title: 'الخاتمون والمجازون',
                subtitle: 'عرض الختمات والإجازات وتصفيتها حسب الرواية',
                onTap: () =>
                    context.pushNamed(AppRoutes.distinguishedStudentsName),
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.star_outline_rounded,
                title: 'مستويات التقييم',
                subtitle: s.evaluationLevels.join('، '),
                onTap: () => _editLevels(context, s.evaluationLevels),
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.notifications_active_outlined,
                title: 'تنبيه الغياب المتتالي',
                subtitle: 'التنبيه بعد ${s.absenceAlertThreshold} حصص متتالية',
                onTap: () => _editThreshold(context, s.absenceAlertThreshold),
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.chat_outlined,
                title: 'قوالب رسائل واتساب',
                subtitle: 'تخصيص رسائل الغياب والتذكير والملخص',
                onTap: () async {
                  await context.pushNamed(AppRoutes.whatsappTemplatesName);
                  if (context.mounted)
                    await context.read<SettingsCubit>().loadSettings();
                },
              ),
              const SizedBox(height: 12),
              SettingsNavCard(
                icon: Icons.cloud_upload_outlined,
                title: 'النسخ الاحتياطي والاستعادة',
                subtitle: backupSubtitle,
                onTap: () async {
                  await context.pushNamed(AppRoutes.backupSettingsName);
                  if (context.mounted)
                    await context.read<SettingsCubit>().loadSettings();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
