import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/monthly_payments_table.dart';
import '../tables/payment_transactions_table.dart';

part 'payment_transactions_dao.g.dart';

@DriftAccessor(tables: [PaymentTransactionsTable, MonthlyPaymentsTable])
class PaymentTransactionsDao extends DatabaseAccessor<AppDatabase>
    with _$PaymentTransactionsDaoMixin {
  PaymentTransactionsDao(super.db);

  Future<List<PaymentTransactionRow>> getTransactionsForPayment(
    int monthlyPaymentId,
  ) {
    return (select(paymentTransactionsTable)
          ..where((t) => t.monthlyPaymentId.equals(monthlyPaymentId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.paidAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<List<PaymentTransactionRow>> getTransactionsForPayments(
    List<int> monthlyPaymentIds,
  ) {
    if (monthlyPaymentIds.isEmpty) return Future.value(const []);
    return (select(paymentTransactionsTable)
          ..where((t) => t.monthlyPaymentId.isIn(monthlyPaymentIds))
          ..orderBy([
            (t) => OrderingTerm.desc(t.paidAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<List<PaymentTransactionRow>> getTransactionsByBatchId(String batchId) {
    return (select(
      paymentTransactionsTable,
    )..where((t) => t.batchId.equals(batchId))).get();
  }

  Future<PaymentTransactionRow> recordSinglePayment({
    required int monthlyPaymentId,
    required double amount,
    required DateTime paidAt,
    String? notes,
  }) {
    return attachedDatabase.transaction(() async {
      final id = await into(paymentTransactionsTable).insert(
        PaymentTransactionsTableCompanion.insert(
          monthlyPaymentId: monthlyPaymentId,
          amount: amount,
          paidAt: Value(paidAt),
          notes: Value(notes),
        ),
      );
      await attachedDatabase.monthlyPaymentsDao
          .recomputePaymentFromTransactions(monthlyPaymentId);
      return (select(
        paymentTransactionsTable,
      )..where((t) => t.id.equals(id))).getSingle();
    });
  }

  Future<int> deleteTransactionAndRecompute(int transactionId) {
    return attachedDatabase.transaction(() async {
      final row = await (select(
        paymentTransactionsTable,
      )..where((t) => t.id.equals(transactionId))).getSingleOrNull();
      if (row == null) return 0;
      final deleted = await (delete(
        paymentTransactionsTable,
      )..where((t) => t.id.equals(transactionId))).go();
      await attachedDatabase.monthlyPaymentsDao
          .recomputePaymentFromTransactions(row.monthlyPaymentId);
      return deleted;
    });
  }

  Future<void> commitBulkPayment({
    required String batchId,
    required List<({int monthlyPaymentId, double amount})> entries,
    required DateTime paidAt,
    String? notes,
  }) {
    return attachedDatabase.transaction(() async {
      final affectedIds = <int>{};
      for (final entry in entries) {
        if (entry.amount <= 0) continue;
        await into(paymentTransactionsTable).insert(
          PaymentTransactionsTableCompanion.insert(
            monthlyPaymentId: entry.monthlyPaymentId,
            batchId: Value(batchId),
            amount: entry.amount,
            paidAt: Value(paidAt),
            notes: Value(notes),
          ),
        );
        affectedIds.add(entry.monthlyPaymentId);
      }
      for (final paymentId in affectedIds) {
        await attachedDatabase.monthlyPaymentsDao
            .recomputePaymentFromTransactions(paymentId);
      }
    });
  }

  Future<int> undoBatchPayment(String batchId) {
    return attachedDatabase.transaction(() async {
      final txns = await getTransactionsByBatchId(batchId);
      if (txns.isEmpty) return 0;
      final affectedIds = txns.map((t) => t.monthlyPaymentId).toSet();
      final deleted = await (delete(
        paymentTransactionsTable,
      )..where((t) => t.batchId.equals(batchId))).go();
      for (final paymentId in affectedIds) {
        await attachedDatabase.monthlyPaymentsDao
            .recomputePaymentFromTransactions(paymentId);
      }
      return deleted;
    });
  }
}
