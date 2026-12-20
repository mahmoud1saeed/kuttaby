import 'package:flutter/material.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/bulk_batch_summary.dart';

class FamilyBatchHistoryList extends StatelessWidget {
  const FamilyBatchHistoryList({
    required this.batches,
    required this.onUndoBatch,
    super.key,
  });

  final List<BulkBatchSummary> batches;
  final Future<void> Function(String batchId, double total) onUndoBatch;

  @override
  Widget build(BuildContext context) {
    if (batches.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        const SizedBox(height: 8),
        ...batches.map(
          (batch) => Card(
            margin: const EdgeInsets.only(bottom: 6),
            child: ListTile(
              dense: true,
              leading: const Icon(Icons.history_rounded),
              title: Text(
                'دفعة مجمعة: ${CurrencyFormatter.format(batch.totalAmount)} (${batch.count} طلاب)',
              ),
              trailing: TextButton.icon(
                onPressed: () => onUndoBatch(batch.batchId, batch.totalAmount),
                icon: const Icon(Icons.undo_rounded, size: 18),
                label: const Text('تراجع'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
