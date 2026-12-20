import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/attendance_enums.dart';
import '../../domain/usecases/get_session_attendance_usecase.dart';
import '../../domain/usecases/mark_session_canceled_usecase.dart';
import '../../domain/usecases/reopen_session_usecase.dart';
import '../../domain/usecases/save_session_attendance_usecase.dart';
import 'attendance_state.dart';

class AttendanceCubit extends Cubit<AttendanceState> {
  AttendanceCubit({
    required this._getSessionAttendance,
    required this._saveSessionAttendance,
    required this._markSessionCanceled,
    required this._reopenSession,
  }) : super(const AttendanceState());

  final GetSessionAttendanceUseCase _getSessionAttendance;
  final SaveSessionAttendanceUseCase _saveSessionAttendance;
  final MarkSessionCanceledUseCase _markSessionCanceled;
  final ReopenSessionUseCase _reopenSession;

  Future<void> load({required int scheduleId, required String date}) async {
    emit(
      state.copyWith(
        status: AttendanceLoadStatus.loading,
        scheduleId: scheduleId,
        date: date,
        clearError: true,
        clearFeedback: true,
      ),
    );
    final result = await _getSessionAttendance(
      scheduleId: scheduleId,
      date: date,
    );
    result.fold(
      onSuccess: (detail) {
        final draft = {
          for (final entry in detail.entries) entry.studentId: entry.status,
        };
        emit(
          state.copyWith(
            status: AttendanceLoadStatus.loaded,
            detail: detail,
            draftStatuses: draft,
          ),
        );
      },
      onFailure: (failure) => emit(
        state.copyWith(
          status: AttendanceLoadStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  void setStudentStatus(int studentId, AttendanceStatus status) {
    final next = Map<int, AttendanceStatus>.from(state.draftStatuses);
    next[studentId] = status;
    emit(
      state.copyWith(
        draftStatuses: next,
        status: AttendanceLoadStatus.loaded,
        clearFeedback: true,
      ),
    );
  }

  Future<String?> save() async {
    emit(
      state.copyWith(
        status: AttendanceLoadStatus.saving,
        clearError: true,
        clearFeedback: true,
      ),
    );
    final result = await _saveSessionAttendance(
      scheduleId: state.scheduleId,
      date: state.date,
      statusesByStudentId: state.draftStatuses,
    );
    return result.fold(
      onSuccess: (_) async {
        await load(scheduleId: state.scheduleId, date: state.date);
        emit(
          state.copyWith(
            status: AttendanceLoadStatus.saved,
            feedbackMessage: 'تم حفظ الحضور بنجاح',
          ),
        );
        return null;
      },
      onFailure: (failure) {
        emit(
          state.copyWith(
            status: AttendanceLoadStatus.loaded,
            errorMessage: failure.message,
          ),
        );
        return failure.message;
      },
    );
  }

  Future<String?> cancelSession({String? reason}) async {
    final result = await _markSessionCanceled(
      scheduleId: state.scheduleId,
      date: state.date,
      reason: reason,
    );
    return result.fold(
      onSuccess: (_) async {
        await load(scheduleId: state.scheduleId, date: state.date);
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> reopenSession() async {
    final result = await _reopenSession(
      scheduleId: state.scheduleId,
      date: state.date,
    );
    return result.fold(
      onSuccess: (_) async {
        await load(scheduleId: state.scheduleId, date: state.date);
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }
}
