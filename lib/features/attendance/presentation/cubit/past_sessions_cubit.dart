import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_schedule_sessions_usecase.dart';
import 'past_sessions_state.dart';

class PastSessionsCubit extends Cubit<PastSessionsState> {
  PastSessionsCubit(this._getScheduleSessions)
    : super(const PastSessionsState());

  final GetScheduleSessionsUseCase _getScheduleSessions;

  Future<void> loadSessions(int scheduleId, {String? monthYear}) async {
    emit(state.copyWith(status: PastSessionsStatus.loading, clearError: true));
    final result = await _getScheduleSessions(scheduleId, monthYear: monthYear);
    result.fold(
      onSuccess: (sessions) => emit(
        state.copyWith(status: PastSessionsStatus.loaded, sessions: sessions),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: PastSessionsStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
