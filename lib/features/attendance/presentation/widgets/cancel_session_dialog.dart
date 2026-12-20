import 'package:flutter/material.dart';

class CancelSessionDialog extends StatefulWidget {
  const CancelSessionDialog({this.initialReason, super.key});

  final String? initialReason;

  @override
  State<CancelSessionDialog> createState() => _CancelSessionDialogState();
}

class _CancelSessionDialogState extends State<CancelSessionDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialReason ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('إلغاء الحصة'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'لن تُحتسب الحصة الملغاة ضمن تنبيهات الغياب المتتالي أو إحصائيات الطلاب.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'سبب الإلغاء (اختياري)',
              hintText: 'مثال: إجازة رسمية، ظروف طارئة...',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('تراجع'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('تأكيد الإلغاء'),
        ),
      ],
    );
  }
}
