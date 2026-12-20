import 'package:flutter/material.dart';

import '../../domain/entities/app_settings.dart';

class EvaluationLevelsDialog extends StatefulWidget {
  const EvaluationLevelsDialog({required this.initialLevels, super.key});

  final List<String> initialLevels;

  @override
  State<EvaluationLevelsDialog> createState() => _EvaluationLevelsDialogState();
}

class _EvaluationLevelsDialogState extends State<EvaluationLevelsDialog> {
  late List<String> _levels;
  final TextEditingController _inputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _levels = List<String>.from(widget.initialLevels);
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _addLevel() {
    final text = _inputController.text.trim();
    if (text.isEmpty || _levels.contains(text)) return;
    setState(() {
      _levels.add(text);
      _inputController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('مستويات التقييم'),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final level in _levels)
                    InputChip(
                      label: Text(level),
                      onDeleted: _levels.length <= 1
                          ? null
                          : () => setState(() => _levels.remove(level)),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      decoration: const InputDecoration(
                        hintText: 'إضافة مستوى جديد...',
                        isDense: true,
                      ),
                      onSubmitted: (_) => _addLevel(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'إضافة',
                    onPressed: _addLevel,
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => setState(
                    () => _levels = List<String>.from(
                      AppSettings.defaultEvaluationLevels,
                    ),
                  ),
                  child: const Text('استعادة الافتراضي'),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _levels.isEmpty
              ? null
              : () => Navigator.of(context).pop(_levels),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}
