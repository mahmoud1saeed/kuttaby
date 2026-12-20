import 'package:flutter/material.dart';

import '../../domain/entities/bulk_payment_allocation.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import 'family_bulk_allocations_list.dart';
import 'family_bulk_payment_controllers.dart';
import 'family_bulk_summary_footer.dart';

class FamilyBulkPaymentSheet extends StatefulWidget {
  const FamilyBulkPaymentSheet({
    required this.bills,
    required this.onCommit,
    super.key,
  });

  final List<MonthlyPaymentSummary> bills;
  final Future<String?> Function(
    List<BulkPaymentAllocation> allocations,
    String? notes,
  )
  onCommit;

  @override
  State<FamilyBulkPaymentSheet> createState() => _FamilyBulkPaymentSheetState();
}

class _FamilyBulkPaymentSheetState extends State<FamilyBulkPaymentSheet> {
  late final FamilyBulkPaymentControllers _ctrls;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _ctrls = FamilyBulkPaymentControllers(widget.bills);
  }

  @override
  void dispose() {
    _ctrls.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final notes = _ctrls.notes.text.trim();
    final err = await widget.onCommit(
      _ctrls.allocations,
      notes.isEmpty ? null : notes,
    );
    if (!mounted) return;
    if (err == null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _saving = false;
        _error = err;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'دفع عائلي مجمع',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _ctrls.lump,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'المبلغ الإجمالي (يوزّع تلقائيًا)',
              ),
              onChanged: (raw) =>
                  setState(() => _ctrls.redistribute(widget.bills, raw)),
            ),
            const SizedBox(height: 12),
            FamilyBulkAllocationsList(
              allocations: _ctrls.allocations,
              controllers: _ctrls.rows,
              onAmountChanged: (i, val) => setState(() {
                _ctrls.allocations[i] = _ctrls.allocations[i].copyWith(
                  amount: val,
                );
              }),
            ),
            FamilyBulkSummaryFooter(
              allocatedSum: _ctrls.allocatedSum,
              notesController: _ctrls.notes,
              saving: _saving,
              error: _error,
              onSubmit: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
