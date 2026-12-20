import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';
import '../widgets/edit_kuttab_name_dialog.dart';
import '../widgets/kuttab_info_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _editName(BuildContext context, String currentName) async {
    final nextName = await showDialog<String>(
      context: context,
      builder: (_) => EditKuttabNameDialog(initialName: currentName),
    );
    if (nextName == null || !context.mounted) return;
    final error = await context.read<SettingsCubit>().updateKuttabName(
      nextName,
    );
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              KuttabInfoTile(
                kuttabName: state.settings.kuttabName,
                onEdit: () => _editName(context, state.settings.kuttabName),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  minVerticalPadding: 14,
                  leading: const Icon(Icons.schedule_rounded),
                  title: const Text('إدارة المواعيد والحلقات'),
                  subtitle: const Text('إضافة وتعديل وإيقاف المواعيد'),
                  trailing: const Icon(Icons.chevron_left_rounded),
                  onTap: () => context.pushNamed(AppRoutes.schedulesName),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  minVerticalPadding: 14,
                  leading: const Icon(Icons.payments_outlined),
                  title: const Text('باقات الاشتراك'),
                  subtitle: const Text('إضافة وتعديل وإيقاف باقات الرسوم'),
                  trailing: const Icon(Icons.chevron_left_rounded),
                  onTap: () => context.pushNamed(AppRoutes.paymentPlansName),
                ),
              ),
              const SizedBox(height: 12),
              const Card(
                child: ListTile(
                  minVerticalPadding: 14,
                  leading: Icon(Icons.cloud_upload_outlined),
                  title: Text('النسخ الاحتياطي والاستعادة'),
                  subtitle: Text('تُتاح في المرحلة الثالثة (M3)'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
