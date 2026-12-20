import '../../../../core/database/app_database.dart';
import '../../domain/entities/bulk_batch_summary.dart';
import '../../domain/entities/monthly_payment_summary.dart';
import 'payment_mapper.dart';

abstract final class PaymentSummaryBuilder {
  static List<MonthlyPaymentSummary> buildSummaries({
    required List<MonthlyPaymentRow> payments,
    required List<StudentRow> students,
    required List<ScheduleRow> schedules,
    required List<FamilyRow> families,
    required List<PaymentTransactionRow> transactions,
  }) {
    final studentMap = {for (final s in students) s.id: s};
    final scheduleMap = {for (final s in schedules) s.id: s.name};
    final familyPhoneMap = {for (final f in families) f.id: f.parentPhone};
    final txnMap = <int, List<PaymentTransactionRow>>{};
    for (final txn in transactions) {
      txnMap.putIfAbsent(txn.monthlyPaymentId, () => []).add(txn);
    }

    final summaries = <MonthlyPaymentSummary>[];
    for (final row in payments) {
      final student = studentMap[row.studentId];
      if (student == null) continue;
      final familyPhone = student.familyId == null
          ? null
          : familyPhoneMap[student.familyId!];
      final contactPhone = (familyPhone?.trim().isNotEmpty ?? false)
          ? familyPhone
          : student.phone;
      summaries.add(
        PaymentMapper.toSummary(
          paymentRow: row,
          studentRow: student,
          scheduleName: student.scheduleId == null
              ? 'بدون ميعاد'
              : (scheduleMap[student.scheduleId!] ?? 'غير محدد'),
          parentPhone: contactPhone,
          transactions: txnMap[row.id] ?? const [],
        ),
      );
    }
    summaries.sort((a, b) => a.studentName.compareTo(b.studentName));
    return summaries;
  }

  static List<BulkBatchSummary> groupBatches(
    List<PaymentTransactionRow> transactions,
  ) {
    final grouped = <String, List<PaymentTransactionRow>>{};
    for (final txn in transactions) {
      final bid = txn.batchId;
      if (bid == null || bid.isEmpty) continue;
      grouped.putIfAbsent(bid, () => []).add(txn);
    }
    final result = grouped.entries.map((entry) {
      final total = entry.value.fold<double>(0, (acc, t) => acc + t.amount);
      final latest = entry.value
          .map((t) => t.paidAt)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      return BulkBatchSummary(
        batchId: entry.key,
        totalAmount: (total * 100).roundToDouble() / 100,
        paidAt: latest,
        count: entry.value.length,
      );
    }).toList();
    result.sort((a, b) => b.paidAt.compareTo(a.paidAt));
    return result;
  }
}
