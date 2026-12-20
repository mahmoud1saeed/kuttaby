import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule_category.dart';
import 'package:kuttaby/features/schedules/domain/usecases/create_schedule_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/delete_schedule_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/get_schedules_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/toggle_schedule_active_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/update_schedule_usecase.dart';
import 'package:kuttaby/features/schedules/presentation/cubit/schedules_cubit.dart';
import 'package:kuttaby/features/schedules/presentation/cubit/schedules_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSchedules extends Mock implements GetSchedulesUseCase {}

class _MockCreateSchedule extends Mock implements CreateScheduleUseCase {}

class _MockUpdateSchedule extends Mock implements UpdateScheduleUseCase {}

class _MockToggleSchedule extends Mock implements ToggleScheduleActiveUseCase {}

class _MockDeleteSchedule extends Mock implements DeleteScheduleUseCase {}

void main() {
  late _MockGetSchedules getSchedules;
  late _MockCreateSchedule createSchedule;
  late _MockUpdateSchedule updateSchedule;
  late _MockToggleSchedule toggleSchedule;
  late _MockDeleteSchedule deleteSchedule;

  const schedule = Schedule(
    id: 1,
    name: 'مسائي بنات',
    category: ScheduleCategory.girls,
    days: ['الأحد'],
    startTime: '16:00',
    endTime: '18:00',
  );

  setUp(() {
    getSchedules = _MockGetSchedules();
    createSchedule = _MockCreateSchedule();
    updateSchedule = _MockUpdateSchedule();
    toggleSchedule = _MockToggleSchedule();
    deleteSchedule = _MockDeleteSchedule();
  });

  SchedulesCubit buildCubit() => SchedulesCubit(
    getSchedules: getSchedules,
    createSchedule: createSchedule,
    updateSchedule: updateSchedule,
    toggleScheduleActive: toggleSchedule,
    deleteSchedule: deleteSchedule,
  );

  blocTest<SchedulesCubit, SchedulesState>(
    'emits loading then loaded when loadSchedules succeeds',
    build: () {
      when(() => getSchedules())
          .thenAnswer((_) async => const Success([schedule]));
      return buildCubit();
    },
    act: (cubit) => cubit.loadSchedules(),
    expect: () => const [
      SchedulesState(status: SchedulesStatus.loading),
      SchedulesState(status: SchedulesStatus.loaded, schedules: [schedule]),
    ],
  );

  blocTest<SchedulesCubit, SchedulesState>(
    'emits loading then error when loadSchedules fails',
    build: () {
      when(() => getSchedules())
          .thenAnswer((_) async => const Err(DatabaseFailure('خطأ')));
      return buildCubit();
    },
    act: (cubit) => cubit.loadSchedules(),
    expect: () => const [
      SchedulesState(status: SchedulesStatus.loading),
      SchedulesState(status: SchedulesStatus.error, errorMessage: 'خطأ'),
    ],
  );
}
