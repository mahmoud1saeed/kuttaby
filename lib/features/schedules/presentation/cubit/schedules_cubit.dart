import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/schedule.dart';
import '../../domain/entities/schedule_category.dart';
import '../../domain/usecases/create_schedule_usecase.dart';
import '../../domain/usecases/delete_schedule_usecase.dart';
import '../../domain/usecases/get_schedules_usecase.dart';
import '../../domain/usecases/toggle_schedule_active_usecase.dart';
import '../../domain/usecases/update_schedule_usecase.dart';
import 'schedules_state.dart';

class SchedulesCubit extends Cubit<SchedulesState> {
  SchedulesCubit({
    required this._getSchedules,
    required this._createSchedule,
    required this._updateSchedule,
    required this._toggleScheduleActive,
    required this._deleteSchedule,
  }) : super(const SchedulesState());

  final GetSchedulesUseCase _getSchedules;
  final CreateScheduleUseCase _createSchedule;
  final UpdateScheduleUseCase _updateSchedule;
  final ToggleScheduleActiveUseCase _toggleScheduleActive;
  final DeleteScheduleUseCase _deleteSchedule;

  Future<void> loadSchedules() async {
    emit(state.copyWith(status: SchedulesStatus.loading, clearError: true));
    final result = await _getSchedules();
    result.fold(
      onSuccess: (items) => emit(
        state.copyWith(status: SchedulesStatus.loaded, schedules: items),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: SchedulesStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> createSchedule({
    required String name,
    required ScheduleCategory category,
    required List<String> days,
    required String startTime,
    required String endTime,
    String? description,
  }) async {
    final result = await _createSchedule(
      name: name,
      category: category,
      days: days,
      startTime: startTime,
      endTime: endTime,
      description: description,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadSchedules();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updateSchedule(Schedule schedule) async {
    final result = await _updateSchedule(schedule);
    return result.fold(
      onSuccess: (_) async {
        await loadSchedules();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> toggleActive(Schedule schedule) async {
    final result = await _toggleScheduleActive(
      id: schedule.id,
      isActive: !schedule.isActive,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadSchedules();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deleteSchedule(int id) async {
    final result = await _deleteSchedule(id);
    return result.fold(
      onSuccess: (_) async {
        await loadSchedules();
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
