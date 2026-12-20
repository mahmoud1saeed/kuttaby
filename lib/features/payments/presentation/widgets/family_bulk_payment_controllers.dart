import 'package:flutter/material.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/billing_calculator.dart';
import '../../domain/entities/bulk_payment_allocation.dart';
import '../../domain/entities/monthly_payment_summary.dart';

class FamilyBulkPaymentControllers {
  FamilyBulkPaymentControllers(List<MonthlyPaymentSummary> bills)
    : lump = TextEditingController(),
      notes = TextEditingController() {
    final totalOpen = bills.fold<double>(
      0,
      (acc, b) => acc + b.payment.remainingAmount,
    );
    lump.text = CurrencyFormatter.format(totalOpen, withUnit: false);
    allocations = BillingCalculator.distributeBulkAmount(
      bills: bills,
      lumpSum: totalOpen,
    );
    syncRowControllers();
  }

  final TextEditingController lump;
  final TextEditingController notes;
  final Map<int, TextEditingController> rows = {};
  late List<BulkPaymentAllocation> allocations;

  double get allocatedSum => BillingCalculator.roundMoney(
    allocations.fold<double>(0, (acc, a) => acc + a.amount),
  );

  void redistribute(List<MonthlyPaymentSummary> bills, String raw) {
    allocations = BillingCalculator.distributeBulkAmount(
      bills: bills,
      lumpSum: double.tryParse(raw.trim()) ?? 0,
    );
    syncRowControllers();
  }

  void syncRowControllers() {
    for (final a in allocations) {
      final text = CurrencyFormatter.format(a.amount, withUnit: false);
      final existing = rows[a.monthlyPaymentId];
      if (existing == null) {
        rows[a.monthlyPaymentId] = TextEditingController(text: text);
      } else {
        existing.text = text;
      }
    }
  }

  void dispose() {
    lump.dispose();
    notes.dispose();
    for (final c in rows.values) {
      c.dispose();
    }
  }
}
