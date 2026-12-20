import 'package:flutter/material.dart';

class ProgressTextFields extends StatelessWidget {
  const ProgressTextFields({
    required this.strengthsController,
    required this.improvementController,
    required this.notesController,
    super.key,
  });

  final TextEditingController strengthsController;
  final TextEditingController improvementController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: strengthsController,
          decoration: const InputDecoration(labelText: 'نقاط القوة (اختياري)'),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: improvementController,
          decoration: const InputDecoration(
            labelText: 'جوانب تحتاج تحسين (اختياري)',
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: notesController,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'ملاحظات (اختياري)'),
        ),
      ],
    );
  }
}
