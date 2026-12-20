import 'package:flutter/material.dart';

import '../../../../core/utils/currency_formatter.dart';

class RecordPaymentDialog extends StatefulWidget {
  const RecordPaymentDialog({
    required this.studentName,
    required this.suggestedAmount,
    super.key,
  });

  final String studentName;
  final double suggestedAmount;

  @override
  State<RecordPaymentDialog> createState() => _RecordPaymentDialogState();
}

class _RecordPaymentDialogState extends State<RecordPaymentDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountCtrl;
  final TextEditingController _notesCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _amountCtrl = TextEditingController(
      text: widget.suggestedAmount > 0
          ? CurrencyFormatter.format(widget.suggestedAmount, withUnit: false)
          : '',
    );
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final amount = double.tryParse(_amountCtrl.text.trim()) ?? 0;
    final notes = _notesCtrl.text.trim();
    Navigator.of(context)
        .pop((amount: amount, notes: notes.isEmpty ? null : notes));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('تسجيل دفعة — ${widget.studentName}'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _amountCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'المبلغ المدفوع'),
              validator: (v) {
                final val = double.tryParse(v?.trim() ?? '');
                if (val == null || val <= 0) return 'أدخل مبلغًا أكبر من صفر';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesCtrl,
              decoration: const InputDecoration(labelText: 'ملاحظة (اختياري)'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(onPressed: _confirm, child: const Text('تسجيل الدفعة')),
      ],
    );
  }
}
