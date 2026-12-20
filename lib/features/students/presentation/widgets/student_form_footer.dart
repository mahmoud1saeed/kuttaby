import 'package:flutter/material.dart';

class StudentFormFooter extends StatelessWidget {
  const StudentFormFooter({
    required this.isEdit,
    required this.saving,
    required this.onSubmit,
    this.error,
    super.key,
  });

  final bool isEdit;
  final bool saving;
  final String? error;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (error != null) ...[
          const SizedBox(height: 8),
          Text(
            error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: saving ? null : onSubmit,
          child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة الطالب'),
        ),
      ],
    );
  }
}
