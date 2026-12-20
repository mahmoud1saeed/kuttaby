import 'package:flutter/material.dart';

class EditKuttabNameDialog extends StatefulWidget {
  const EditKuttabNameDialog({required this.initialName, super.key});

  final String initialName;

  @override
  State<EditKuttabNameDialog> createState() => _EditKuttabNameDialogState();
}

class _EditKuttabNameDialogState extends State<EditKuttabNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تعديل اسم الكُتّاب'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(labelText: 'اسم الكُتّاب'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}
