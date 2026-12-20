import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/usecases/generate_month_billing_usecase.dart';
import '../../domain/usecases/generate_student_month_bill_usecase.dart';
import '../../domain/usecases/get_student_payments_usecase.dart';
import '../../domain/usecases/record_payment_usecase.dart';
import '../../domain/usecases/set_monthly_exemption_usecase.dart';
import 'student_payments_state.dart';

class StudentPaymentsCubit extends Cubit<StudentPaymentsState> {
  StudentPaymentsCubit({
    required this._generateMonthBilling,
    required this._generateStudentMonthBill,
    required this._getStudentPayments,
    required this._recordPayment,
    required this._setMonthlyExemption,
  }) : super(const StudentPaymentsState());

  final GenerateMonthBillingUseCase _generateMonthBilling;
  final GenerateStudentMonthBillUseCase _generateStudentMonthBill;
  final GetStudentPaymentsUseCase _getStudentPayments;
  final RecordPaymentUseCase _recordPayment;
  final SetMonthlyExemptionUseCase _setMonthlyExemption;

  Future<void> loadStudentPayments(int studentId) async {
    emit(
      state.copyWith(status: StudentPaymentsStatus.loading, clearError: true),
    );
    await _generateMonthBilling(MonthYearHelper.current());
    final res = await _getStudentPayments(studentId);
    res.fold(
      onSuccess: (items) => emit(
        state.copyWith(status: StudentPaymentsStatus.loaded, payments: items),
      ),
      onFailure: (f) => emit(
        state.copyWith(
          status: StudentPaymentsStatus.error,
          errorMessage: f.message,
        ),
      ),
    );
  }

  Future<String?> recordPayment({
    required int studentId,
    required int monthlyPaymentId,
    required double amount,
    String? notes,
  }) async {
    final res = await _recordPayment(
      monthlyPaymentId: monthlyPaymentId,
      amount: amount,
      notes: notes,
    );
    return res.fold(
      onSuccess: (_) async {
        await loadStudentPayments(studentId);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  Future<String?> toggleMonthExempt({
    required int studentId,
    required int monthlyPaymentId,
    required bool exempt,
  }) async {
    final res = await _setMonthlyExemption(
      monthlyPaymentId: monthlyPaymentId,
      exempt: exempt,
    );
    return res.fold(
      onSuccess: (_) async {
        await loadStudentPayments(studentId);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }

  Future<String?> addPastMonthBill({
    required int studentId,
    required String monthYear,
  }) async {
    final res = await _generateStudentMonthBill(
      studentId: studentId,
      monthYear: monthYear,
    );
    return res.fold(
      onSuccess: (_) async {
        await loadStudentPayments(studentId);
        return null;
      },
      onFailure: (f) async => f.message,
    );
  }
}
