import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule_category.dart';
import 'package:kuttaby/features/schedules/domain/repositories/schedules_repository.dart';
import 'package:kuttaby/features/schedules/domain/usecases/create_schedule_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/toggle_schedule_active_usecase.dart';
import 'package:kuttaby/features/schedules/domain/usecases/update_schedule_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockSchedulesRepository extends Mock implements SchedulesRepository {}

void main() {
  late _MockSchedulesRepository repository;
  late CreateScheduleUseCase createSchedule;
  late UpdateScheduleUseCase updateSchedule;
  late ToggleScheduleActiveUseCase toggleActive;

  setUpAll(() {
    registerFallbackValue(ScheduleCategory.boys);
  });

  setUp(() {
    repository = _MockSchedulesRepository();
    createSchedule = CreateScheduleUseCase(repository);
    updateSchedule = UpdateScheduleUseCase(repository);
    toggleActive = ToggleScheduleActiveUseCase(repository);
  });

  const sample = Schedule(
    id: 1,
    name: 'صباحي صبيان',
    category: ScheduleCategory.boys,
    days: ['السبت', 'الإثنين'],
    startTime: '08:00',
    endTime: '10:00',
  );

  test('createSchedule returns ValidationFailure for empty name', () async {
    final result = await createSchedule(
      name: '   ',
      category: ScheduleCategory.boys,
      days: const ['السبت'],
      startTime: '08:00',
      endTime: '10:00',
    );
    expect(result.failureOrNull, isA<ValidationFailure>());
    verifyNever(
      () => repository.createSchedule(
        name: any(named: 'name'),
        category: any(named: 'category'),
        days: any(named: 'days'),
        startTime: any(named: 'startTime'),
        endTime: any(named: 'endTime'),
        description: any(named: 'description'),
      ),
    );
  });

  test('createSchedule returns ValidationFailure when days empty', () async {
    final result = await createSchedule(
      name: 'صباحي',
      category: ScheduleCategory.boys,
      days: const [],
      startTime: '08:00',
      endTime: '10:00',
    );
    expect(result.failureOrNull, isA<ValidationFailure>());
  });

  test('createSchedule trims name and delegates to repository', () async {
    when(
      () => repository.createSchedule(
        name: 'صباحي صبيان',
        category: ScheduleCategory.boys,
        days: ['السبت', 'الإثنين'],
        startTime: '08:00',
        endTime: '10:00',
        description: null,
      ),
    ).thenAnswer((_) async => const Success(sample));

    final result = await createSchedule(
      name: '  صباحي صبيان  ',
      category: ScheduleCategory.boys,
      days: const ['السبت', 'الإثنين'],
      startTime: '08:00',
      endTime: '10:00',
      description: '   ',
    );

    expect(result.dataOrNull, sample);
  });

  test('updateSchedule rejects empty name', () async {
    final result = await updateSchedule(sample.copyWith(name: ''));
    expect(result.failureOrNull, isA<ValidationFailure>());
  });

  test('toggleActive delegates soft-delete flag to repository', () async {
    when(() => repository.setScheduleActive(id: 1, isActive: false))
        .thenAnswer((_) async => const Success(null));

    final result = await toggleActive(id: 1, isActive: false);
    expect(result.isSuccess, isTrue);
  });
}
