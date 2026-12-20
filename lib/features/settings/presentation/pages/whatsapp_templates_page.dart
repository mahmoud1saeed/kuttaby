import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/whatsapp_templates.dart';
import '../cubit/settings_cubit.dart';
import '../widgets/whatsapp_template_editor_card.dart';

class WhatsappTemplatesPage extends StatefulWidget {
  const WhatsappTemplatesPage({super.key});

  @override
  State<WhatsappTemplatesPage> createState() => _WhatsappTemplatesPageState();
}

class _WhatsappTemplatesPageState extends State<WhatsappTemplatesPage> {
  final Map<WhatsAppTemplateType, TextEditingController> _controllers = {};
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    for (final type in WhatsAppTemplateType.values) {
      _controllers[type] = TextEditingController();
    }
    _syncFromCubit();
  }

  Future<void> _syncFromCubit() async {
    final cubit = context.read<SettingsCubit>();
    await cubit.loadSettings();
    if (!mounted) return;
    final templates = cubit.state.settings.whatsappTemplates;
    for (final type in WhatsAppTemplateType.values) {
      _controllers[type]!.text = templates.byType(type);
    }
    setState(() => _initialized = true);
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final defaults = const WhatsAppTemplates();
    final updated = WhatsAppTemplates(
      absenceNotice: _textOrDefault(
        WhatsAppTemplateType.absenceNotice,
        defaults.absenceNotice,
      ),
      paymentReminder: _textOrDefault(
        WhatsAppTemplateType.paymentReminder,
        defaults.paymentReminder,
      ),
      monthlySummarySingle: _textOrDefault(
        WhatsAppTemplateType.monthlySummarySingle,
        defaults.monthlySummarySingle,
      ),
      monthlySummaryFamily: _textOrDefault(
        WhatsAppTemplateType.monthlySummaryFamily,
        defaults.monthlySummaryFamily,
      ),
    );
    final err = await context.read<SettingsCubit>().updateWhatsappTemplates(
      updated,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(err ?? 'تم حفظ قوالب واتساب بنجاح')));
  }

  String _textOrDefault(WhatsAppTemplateType type, String fallback) {
    final text = _controllers[type]!.text.trim();
    return text.isEmpty ? fallback : text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قوالب رسائل واتساب'),
        actions: [
          TextButton.icon(
            onPressed: _initialized ? _save : null,
            icon: const Icon(Icons.save_outlined),
            label: const Text('حفظ'),
          ),
        ],
      ),
      body: !_initialized
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final type in WhatsAppTemplateType.values) ...[
                  WhatsappTemplateEditorCard(
                    type: type,
                    controller: _controllers[type]!,
                    onReset: () {
                      _controllers[type]!.text = const WhatsAppTemplates()
                          .byType(type);
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('حفظ القوالب'),
                ),
              ],
            ),
    );
  }
}
