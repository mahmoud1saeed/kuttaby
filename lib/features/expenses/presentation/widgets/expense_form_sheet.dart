import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/expense_category.dart';
import 'expense_form_fields.dart';

typedef ExpenseSubmit = Future<String?> Function({
  required String title,
  required double amount,
  required ExpenseCategory category,
  required String date,
  String? notes,
});

class ExpenseFormSheet extends StatefulWidget {
  const ExpenseFormSheet({
    required this.defaultMonthYear,
    required this.onSubmit,
    this.initialExpense,
    super.key,
  });

  final String defaultMonthYear;
  final Expense? initialExpense;
  final ExpenseSubmit onSubmit;

  @override
  State<ExpenseFormSheet> createState() => _ExpenseFormSheetState();
}

class _ExpenseFormSheetState extends State<ExpenseFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _dateCtrl;
  late final TextEditingController _notesCtrl;
  late ExpenseCategory _category;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final e = widget.initialExpense;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _amountCtrl = TextEditingController(
      text: e == null ? '' : e.amount.toString(),
    );
    final today = MonthYearHelper.dateToIso(DateTime.now());
    _dateCtrl = TextEditingController(text: e?.date ?? today);
    _notesCtrl = TextEditingController(text: e?.notes ?? '');
    _category = e?.category ?? ExpenseCategory.supplies;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    _dateCtrl.dispose();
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
      title: _titleCtrl.text,
      amount: double.tryParse(_amountCtrl.text.trim()) ?? 0,
      category: _category,
      date: _dateCtrl.text.trim(),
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
    final isEdit = widget.initialExpense != null;
    return SafeArea(
      top: false,
      child: Padding(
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
                  isEdit ? 'تعديل المصروف' : 'إضافة مصروف جديد',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                ExpenseFormFields(
                  titleController: _titleCtrl,
                  amountController: _amountCtrl,
                  dateController: _dateCtrl,
                  notesController: _notesCtrl,
                  category: _category,
                  onCategoryChanged: (v) => setState(() => _category = v),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _saving ? null : _submit,
                  child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة المصروف'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
