import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/families/domain/usecases/get_families_usecase.dart';
import 'package:kuttaby/features/payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule.dart';
import 'package:kuttaby/features/schedules/domain/entities/schedule_category.dart';
import 'package:kuttaby/features/schedules/domain/usecases/get_schedules_usecase.dart';
import 'package:kuttaby/features/students/domain/entities/student.dart';
import 'package:kuttaby/features/students/domain/entities/student_filter.dart';
import 'package:kuttaby/features/students/domain/usecases/create_student_usecase.dart';
import 'package:kuttaby/features/students/domain/usecases/get_students_usecase.dart';
import 'package:kuttaby/features/students/presentation/cubit/students_cubit.dart';
import 'package:kuttaby/features/students/presentation/cubit/students_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetStudents extends Mock implements GetStudentsUseCase {}

class _MockCreateStudent extends Mock implements CreateStudentUseCase {}

class _MockGetSchedules extends Mock implements GetSchedulesUseCase {}

class _MockGetFamilies extends Mock implements GetFamiliesUseCase {}

class _MockGetPlans extends Mock implements GetPaymentPlansUseCase {}

void main() {
  late _MockGetStudents getStudents;
  late _MockCreateStudent createStudent;
  late _MockGetSchedules getSchedules;
  late _MockGetFamilies getFamilies;
  late _MockGetPlans getPlans;

  final student = Student(
    id: 1,
    name: 'بلال',
    scheduleId: 1,
    createdAt: DateTime(2026, 1, 1),
  );
  const schedule = Schedule(
    id: 1,
    name: 'صباحي',
    category: ScheduleCategory.boys,
    days: ['السبت'],
    startTime: '08:00',
    endTime: '10:00',
  );

  setUp(() {
    getStudents = _MockGetStudents();
    createStudent = _MockCreateStudent();
    getSchedules = _MockGetSchedules();
    getFamilies = _MockGetFamilies();
    getPlans = _MockGetPlans();
  });

  StudentsCubit buildCubit() => StudentsCubit(
    getStudents: getStudents,
    createStudent: createStudent,
    getSchedules: getSchedules,
    getFamilies: getFamilies,
    getPlans: getPlans,
  );

  blocTest<StudentsCubit, StudentsState>(
    'loadAll emits loading then loaded with schedules, families, students',
    build: () {
      when(() => getSchedules())
          .thenAnswer((_) async => const Success([schedule]));
      when(() => getFamilies()).thenAnswer((_) async => const Success([]));
      when(() => getPlans(activeOnly: true))
          .thenAnswer((_) async => const Success([]));
      when(() => getStudents(const StudentFilter()))
          .thenAnswer((_) async => Success([student]));
      return buildCubit();
    },
    act: (cubit) => cubit.loadAll(),
    expect: () => [
      const StudentsState(status: StudentsStatus.loading),
      StudentsState(
        status: StudentsStatus.loaded,
        students: [student],
        schedules: const [schedule],
      ),
    ],
  );
}
