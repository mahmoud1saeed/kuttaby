import 'package:flutter/material.dart';

import '../../domain/entities/bulk_payment_allocation.dart';
import 'family_bulk_allocation_row.dart';

class FamilyBulkAllocationsList extends StatelessWidget {
  const FamilyBulkAllocationsList({
    required this.allocations,
    required this.controllers,
    required this.onAmountChanged,
    super.key,
  });

  final List<BulkPaymentAllocation> allocations;
  final Map<int, TextEditingController> controllers;
  final void Function(int index, double value) onAmountChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < allocations.length; i++)
          FamilyBulkAllocationRow(
            allocation: allocations[i],
            controller: controllers[allocations[i].monthlyPaymentId]!,
            onChanged: (val) => onAmountChanged(i, val),
          ),
      ],
    );
  }
}
