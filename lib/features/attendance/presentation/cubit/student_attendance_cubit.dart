import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/usecases/get_student_monthly_attendance_usecase.dart';
import 'student_attendance_state.dart';

class StudentAttendanceCubit extends Cubit<StudentAttendanceState> {
  StudentAttendanceCubit(this._getMonthlyAttendance)
    : super(const StudentAttendanceState());

  final GetStudentMonthlyAttendanceUseCase _getMonthlyAttendance;

  Future<void> loadMonth({required int studentId, String? monthYear}) async {
    final target = monthYear ?? MonthYearHelper.current();
    emit(
      state.copyWith(
        status: StudentAttendanceStatus.loading,
        monthYear: target,
        clearError: true,
      ),
    );
    final result = await _getMonthlyAttendance(
      studentId: studentId,
      monthYear: target,
    );
    result.fold(
      onSuccess: (summary) => emit(
        state.copyWith(
          status: StudentAttendanceStatus.loaded,
          monthYear: target,
          summary: summary,
        ),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentAttendanceStatus.error,
          monthYear: target,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
