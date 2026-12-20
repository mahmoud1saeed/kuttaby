import 'package:flutter/material.dart';

import '../../domain/entities/family.dart';
import 'family_form_fields.dart';

typedef FamilyFormSubmit = Future<String?> Function({
  required String parentName,
  required String parentPhone,
  String? alternativePhone,
  String? relationship,
  String? notes,
});

class FamilyFormSheet extends StatefulWidget {
  const FamilyFormSheet({
    required this.onSubmit,
    this.initialFamily,
    super.key,
  });

  final Family? initialFamily;
  final FamilyFormSubmit onSubmit;

  @override
  State<FamilyFormSheet> createState() => _FamilyFormSheetState();
}

class _FamilyFormSheetState extends State<FamilyFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _altPhoneCtrl;
  late final TextEditingController _relationCtrl;
  late final TextEditingController _notesCtrl;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final f = widget.initialFamily;
    _nameCtrl = TextEditingController(text: f?.parentName ?? '');
    _phoneCtrl = TextEditingController(text: f?.parentPhone ?? '');
    _altPhoneCtrl = TextEditingController(text: f?.alternativePhone ?? '');
    _relationCtrl = TextEditingController(text: f?.relationship ?? '');
    _notesCtrl = TextEditingController(text: f?.notes ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _altPhoneCtrl.dispose();
    _relationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(
      parentName: _nameCtrl.text,
      parentPhone: _phoneCtrl.text,
      alternativePhone: _altPhoneCtrl.text,
      relationship: _relationCtrl.text,
      notes: _notesCtrl.text,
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
    final isEdit = widget.initialFamily != null;
    final bottom = MediaQuery.of(context).viewInsets.bottom + 24;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottom),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEdit ? 'تعديل بيانات العائلة' : 'إضافة عائلة جديدة',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              FamilyFormFields(
                nameController: _nameCtrl,
                phoneController: _phoneCtrl,
                altPhoneController: _altPhoneCtrl,
                relationController: _relationCtrl,
                notesController: _notesCtrl,
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة العائلة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
