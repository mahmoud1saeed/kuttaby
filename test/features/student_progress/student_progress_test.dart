import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/features/student_progress/data/datasources/student_progress_local_datasource.dart';
import 'package:kuttaby/features/student_progress/data/repositories/student_progress_repository_impl.dart';
import 'package:kuttaby/features/student_progress/domain/usecases/add_student_progress_usecase.dart';
import 'package:kuttaby/features/student_progress/domain/usecases/get_student_progress_usecase.dart';

void main() {
  late AppDatabase db;
  late AddStudentProgressUseCase addProgress;
  late GetStudentProgressUseCase getProgress;
  late int studentId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final repo = StudentProgressRepositoryImpl(
      StudentProgressLocalDataSource(db.studentProgressDao),
    );
    addProgress = AddStudentProgressUseCase(repo);
    getProgress = GetStudentProgressUseCase(repo);

    final scheduleId = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'صباحي',
        category: 'boys',
        days: 'السبت',
        startTime: '08:00',
        endTime: '10:00',
      ),
    );
    studentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'أحمد',
        scheduleId: Value(scheduleId),
      ),
    );
  });

  tearDown(() async => db.close());

  test('rejects invalid date or completely empty evaluation', () async {
    final badDate = await addProgress(
      studentId: studentId,
      date: '20-12-2026',
      memorizationLevel: 'ممتاز',
    );
    expect(badDate.failureOrNull, isA<ValidationFailure>());

    final empty = await addProgress(studentId: studentId, date: '2026-12-20');
    expect(empty.failureOrNull, isA<ValidationFailure>());
  });

  test('keeps append-only chronological history without overwriting', () async {
    final first = await addProgress(
      studentId: studentId,
      date: '2026-12-01',
      memorizationLevel: 'جيد',
      notes: 'تقدم ملحوظ',
    );
    final second = await addProgress(
      studentId: studentId,
      date: '2026-12-10',
      memorizationLevel: 'ممتاز',
      tajweedLevel: 'جيد جدًا',
      strengths: 'مراجعة يومية',
    );
    final third = await addProgress(
      studentId: studentId,
      date: '2026-12-10',
      behaviorLevel: 'ممتاز',
    );

    expect(first.isSuccess, isTrue);
    expect(second.isSuccess, isTrue);
    expect(third.isSuccess, isTrue);

    final timeline = (await getProgress(studentId)).dataOrNull!;
    expect(timeline, hasLength(3));
    expect(timeline[0].date, '2026-12-10');
    expect(timeline[0].behaviorLevel, 'ممتاز');
    expect(timeline[1].date, '2026-12-10');
    expect(timeline[1].memorizationLevel, 'ممتاز');
    expect(timeline[2].date, '2026-12-01');
    expect(timeline[2].memorizationLevel, 'جيد');
  });
}
