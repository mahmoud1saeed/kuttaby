import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/students/domain/entities/student.dart';
import 'package:kuttaby/features/students/domain/entities/student_enums.dart';
import 'package:kuttaby/features/students/domain/repositories/students_repository.dart';
import 'package:kuttaby/features/students/domain/usecases/archive_student_usecase.dart';
import 'package:kuttaby/features/students/domain/usecases/create_student_usecase.dart';
import 'package:kuttaby/features/students/domain/usecases/restore_student_usecase.dart';
import 'package:kuttaby/features/students/domain/usecases/transfer_student_schedule_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockStudentsRepository extends Mock implements StudentsRepository {}

void main() {
  late _MockStudentsRepository repository;
  late CreateStudentUseCase createStudent;
  late TransferStudentScheduleUseCase transferSchedule;
  late ArchiveStudentUseCase archiveStudent;
  late RestoreStudentUseCase restoreStudent;

  setUp(() {
    repository = _MockStudentsRepository();
    createStudent = CreateStudentUseCase(repository);
    transferSchedule = TransferStudentScheduleUseCase(repository);
    archiveStudent = ArchiveStudentUseCase(repository);
    restoreStudent = RestoreStudentUseCase(repository);
  });

  test('createStudent rejects empty name', () async {
    final res = await createStudent(name: '   ', scheduleId: 1);
    expect(res.failureOrNull, isA<ValidationFailure>());
  });

  test('createStudent rejects negative custom amount', () async {
    final res = await createStudent(
      name: 'عمر',
      scheduleId: 1,
      feeType: FeeType.custom,
      customAmount: -50,
    );
    expect(res.failureOrNull, isA<ValidationFailure>());
  });

  test('createStudent passes trimmed name for exempt student', () async {
    final student = Student(
      id: 1,
      name: 'عمر',
      scheduleId: 1,
      feeType: FeeType.exempt,
      createdAt: DateTime(2026, 1, 1),
    );
    when(
      () => repository.createStudent(
        name: 'عمر',
        scheduleId: 1,
        birthDate: null,
        phone: null,
        planId: null,
        familyId: null,
        feeType: FeeType.exempt,
        customAmount: null,
        discountType: null,
        discountValue: null,
        notes: null,
      ),
    ).thenAnswer((_) async => Success(student));

    final res = await createStudent(
      name: '  عمر  ',
      scheduleId: 1,
      feeType: FeeType.exempt,
      customAmount: 100,
    );
    expect(res.dataOrNull, student);
  });

  test('transfer, archive, restore delegate cleanly to repository', () async {
    when(
      () => repository.transferStudentSchedule(studentId: 1, newScheduleId: 2),
    ).thenAnswer((_) async => const Success(null));
    when(() => repository.archiveStudent(1))
        .thenAnswer((_) async => const Success(null));
    when(() => repository.restoreStudent(1))
        .thenAnswer((_) async => const Success(null));

    expect(
      (await transferSchedule(studentId: 1, newScheduleId: 2)).isSuccess,
      isTrue,
    );
    expect((await archiveStudent(1)).isSuccess, isTrue);
    expect((await restoreStudent(1)).isSuccess, isTrue);
  });
}
