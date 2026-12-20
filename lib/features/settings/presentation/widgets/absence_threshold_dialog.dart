import 'package:flutter/material.dart';

class AbsenceThresholdDialog extends StatefulWidget {
  const AbsenceThresholdDialog({required this.initialThreshold, super.key});

  final int initialThreshold;

  @override
  State<AbsenceThresholdDialog> createState() => _AbsenceThresholdDialogState();
}

class _AbsenceThresholdDialogState extends State<AbsenceThresholdDialog> {
  late int _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialThreshold;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تنبيه الغياب المتتالي'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'عدد الحصص المتتالية (غير الملغاة) التي يظهر بعدها تنبيه للطالب في الرئيسية.',
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                onPressed: _value > 1 ? () => setState(() => _value--) : null,
                icon: const Icon(Icons.remove_rounded),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  '$_value حصص',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton.filledTonal(
                onPressed: _value < 30 ? () => setState(() => _value++) : null,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [2, 3, 4, 5]
                .map(
                  (preset) => ChoiceChip(
                    label: Text('$preset'),
                    selected: _value == preset,
                    onSelected: (_) => setState(() => _value = preset),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_value),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}
