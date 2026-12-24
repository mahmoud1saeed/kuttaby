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
  static final _visibleTypes = WhatsAppTemplateType.values
      .where((t) => t != WhatsAppTemplateType.absenceNotice)
      .toList();
  final Map<WhatsAppTemplateType, TextEditingController> _controllers = {};
  bool _initialized = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    for (final type in _visibleTypes) {
      _controllers[type] = TextEditingController();
    }
    _syncFromCubit();
  }

  Future<void> _syncFromCubit() async {
    final cubit = context.read<SettingsCubit>();
    await cubit.loadSettings();
    if (!mounted) {
      return;
    }
    _applyToControllers(cubit.state.settings.whatsappTemplates);
    setState(() => _initialized = true);
  }

  void _applyToControllers(WhatsAppTemplates templates) {
    for (final type in _visibleTypes) {
      _controllers[type]!.text = templates.byType(type);
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  WhatsAppTemplates get _currentTemplates =>
      context.read<SettingsCubit>().state.settings.whatsappTemplates;

  Future<void> _persist(WhatsAppTemplates updated, String successMsg) async {
    setState(() => _saving = true);
    final err = await context.read<SettingsCubit>().updateWhatsappTemplates(
      updated,
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (err == null) _applyToControllers(_currentTemplates);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(err ?? successMsg)));
  }

  Future<void> _save() async {
    var updated = _currentTemplates;
    for (final type in _visibleTypes) {
      final text = _controllers[type]!.text.trim();
      if (text.isNotEmpty) updated = updated.copyWithType(type, text);
    }
    await _persist(updated, 'تم حفظ قوالب واتساب بنجاح');
  }

  Future<void> _resetSingle(WhatsAppTemplateType type) async {
    final defaultValue = const WhatsAppTemplates().byType(type);
    await _persist(
      _currentTemplates.copyWithType(type, defaultValue),
      'تمت استعادة القالب الافتراضي وحفظه بنجاح',
    );
  }

  Future<void> _resetAll() async {
    await _persist(
      const WhatsAppTemplates().copyWith(
        absenceNotice: _currentTemplates.absenceNotice,
      ),
      'تمت استعادة جميع القوالب الافتراضية وحفظها بنجاح',
    );
  }

  @override
  Widget build(BuildContext context) {
    final canAct = _initialized && !_saving;
    return Scaffold(
      appBar: AppBar(
        title: const Text('قوالب رسائل واتساب'),
        actions: [
          TextButton.icon(
            onPressed: canAct ? _save : null,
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
                for (final type in _visibleTypes) ...[
                  WhatsappTemplateEditorCard(
                    type: type,
                    controller: _controllers[type]!,
                    enabled: canAct,
                    onReset: () => _resetSingle(type),
                  ),
                  const SizedBox(height: 12),
                ],
                FilledButton.icon(
                  onPressed: canAct ? _save : null,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('حفظ القوالب'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: canAct ? _resetAll : null,
                  icon: const Icon(Icons.restore_rounded),
                  label: const Text('استعادة الافتراضي'),
                ),
              ],
            ),
    );
  }
}
