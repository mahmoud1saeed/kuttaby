import 'package:flutter/material.dart';

import '../../domain/entities/payment_plan.dart';
import 'payment_plan_form_fields.dart';

typedef PaymentPlanSubmit = Future<String?> Function({
  required String name,
  required double defaultAmount,
  int? daysPerWeek,
  String? description,
});

class PaymentPlanFormSheet extends StatefulWidget {
  const PaymentPlanFormSheet({
    required this.onSubmit,
    this.initialPlan,
    super.key,
  });

  final PaymentPlan? initialPlan;
  final PaymentPlanSubmit onSubmit;

  @override
  State<PaymentPlanFormSheet> createState() => _PaymentPlanFormSheetState();
}

class _PaymentPlanFormSheetState extends State<PaymentPlanFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _daysCtrl;
  late final TextEditingController _descCtrl;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final p = widget.initialPlan;
    _nameCtrl = TextEditingController(text: p?.name ?? '');
    _amountCtrl = TextEditingController(
      text: p == null ? '' : p.defaultAmount.toString(),
    );
    _daysCtrl = TextEditingController(text: p?.daysPerWeek?.toString() ?? '');
    _descCtrl = TextEditingController(text: p?.description ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _amountCtrl.dispose();
    _daysCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final daysRaw = _daysCtrl.text.trim();
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(
      name: _nameCtrl.text,
      defaultAmount: double.tryParse(_amountCtrl.text.trim()) ?? -1,
      daysPerWeek: daysRaw.isEmpty ? null : int.tryParse(daysRaw),
      description: _descCtrl.text,
    );
    if (!mounted) return;
    if (message == null) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _saving = false;
        _error = message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialPlan != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEdit ? 'تعديل باقة الاشتراك' : 'إضافة باقة جديدة',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              PaymentPlanFormFields(
                nameController: _nameCtrl,
                amountController: _amountCtrl,
                daysController: _daysCtrl,
                descriptionController: _descCtrl,
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة الباقة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
