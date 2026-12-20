import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/monthly_payments_dao.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';
import '../../../../core/database/daos/payment_transactions_dao.dart';
import '../../../../core/database/daos/schedules_dao.dart';
import '../../../../core/database/daos/students_dao.dart';

class PaymentsLocalDataSource {
  const PaymentsLocalDataSource(
    this._paymentsDao,
    this._transactionsDao,
    this._studentsDao,
    this._plansDao,
    this._schedulesDao,
    this._familiesDao,
  );

  final MonthlyPaymentsDao _paymentsDao;
  final PaymentTransactionsDao _transactionsDao;
  final StudentsDao _studentsDao;
  final PaymentPlansDao _plansDao;
  final SchedulesDao _schedulesDao;
  final FamiliesDao _familiesDao;

  Future<List<StudentRow>> getActiveStudents() =>
      _studentsDao.getStudents(isActive: true);

  Future<List<StudentRow>> getAllStudents() => _studentsDao.getStudents();

  Future<StudentRow?> getStudentById(int id) => _studentsDao.getStudentById(id);

  Future<List<StudentRow>> getFamilyMembers(int familyId) async {
    final all = await _studentsDao.getStudents();
    return all.where((s) => s.familyId == familyId).toList();
  }

  Future<List<PaymentPlanRow>> getAllPlans() => _plansDao.getAllPlans();

  Future<List<ScheduleRow>> getAllSchedules() =>
      _schedulesDao.getAllSchedules();

  Future<List<FamilyRow>> getAllFamilies() => _familiesDao.getAllFamilies();

  Future<List<MonthlyPaymentRow>> getPaymentsForMonth(String monthYear) =>
      _paymentsDao.getPaymentsForMonth(monthYear);

  Future<List<MonthlyPaymentRow>> getPaymentsForStudentsAndMonth({
    required List<int> studentIds,
    required String monthYear,
  }) => _paymentsDao.getPaymentsForStudentsAndMonth(
    studentIds: studentIds,
    monthYear: monthYear,
  );

  Future<List<MonthlyPaymentRow>> getPaymentsForStudent(int studentId) =>
      _paymentsDao.getPaymentsForStudent(studentId);

  Future<MonthlyPaymentRow?> getPaymentById(int id) =>
      _paymentsDao.getPaymentById(id);

  Future<MonthlyPaymentRow?> getPaymentByStudentAndMonth({
    required int studentId,
    required String monthYear,
  }) => _paymentsDao.getPaymentByStudentAndMonth(
    studentId: studentId,
    monthYear: monthYear,
  );

  Future<int> insertPayment(MonthlyPaymentsTableCompanion entry) =>
      _paymentsDao.insertPayment(entry);

  Future<int> updatePaymentState({
    required int id,
    required double paidAmount,
    required String status,
    String? notes,
  }) => _paymentsDao.updatePaymentState(
    id: id,
    paidAmount: paidAmount,
    status: status,
    notes: notes,
  );

  Future<MonthlyPaymentRow> recomputePayment(int monthlyPaymentId) =>
      _paymentsDao.recomputePaymentFromTransactions(monthlyPaymentId);

  Future<List<PaymentTransactionRow>> getTransactionsForPayment(
    int monthlyPaymentId,
  ) => _transactionsDao.getTransactionsForPayment(monthlyPaymentId);

  Future<List<PaymentTransactionRow>> getTransactionsForPayments(
    List<int> monthlyPaymentIds,
  ) => _transactionsDao.getTransactionsForPayments(monthlyPaymentIds);

  Future<PaymentTransactionRow> recordSinglePayment({
    required int monthlyPaymentId,
    required double amount,
    required DateTime paidAt,
    String? notes,
  }) => _transactionsDao.recordSinglePayment(
    monthlyPaymentId: monthlyPaymentId,
    amount: amount,
    paidAt: paidAt,
    notes: notes,
  );

  Future<int> deleteTransactionAndRecompute(int transactionId) =>
      _transactionsDao.deleteTransactionAndRecompute(transactionId);

  Future<void> commitBulkPayment({
    required String batchId,
    required List<({int monthlyPaymentId, double amount})> entries,
    required DateTime paidAt,
    String? notes,
  }) => _transactionsDao.commitBulkPayment(
    batchId: batchId,
    entries: entries,
    paidAt: paidAt,
    notes: notes,
  );

  Future<int> undoBatchPayment(String batchId) =>
      _transactionsDao.undoBatchPayment(batchId);
}
