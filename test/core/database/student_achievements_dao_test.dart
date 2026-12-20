import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';

void main() {
  late AppDatabase db;
  late int studentId;
  late int otherStudentId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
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
    otherStudentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'بلال',
        scheduleId: Value(scheduleId),
      ),
    );
  });

  tearDown(() async => db.close());

  test('supports CRUD, ordering, and type/riwayah filters', () async {
    final firstId = await db.studentAchievementsDao.insertAchievement(
      StudentAchievementsTableCompanion.insert(
        studentId: studentId,
        type: 'khatmah',
        riwayah: const Value('حفص عن عاصم'),
        achievedDate: '2026-01-10',
        notes: const Value('أول ختمة'),
      ),
    );
    final secondId = await db.studentAchievementsDao.insertAchievement(
      StudentAchievementsTableCompanion.insert(
        studentId: studentId,
        type: 'ijazah',
        riwayah: const Value('ورش عن نافع'),
        achievedDate: '2026-05-20',
      ),
    );
    await db.studentAchievementsDao.insertAchievement(
      StudentAchievementsTableCompanion.insert(
        studentId: otherStudentId,
        type: 'khatmah',
        riwayah: const Value('ورش عن نافع'),
        achievedDate: '2026-06-01',
      ),
    );

    final forStudent = await db.studentAchievementsDao
        .getAchievementsForStudent(studentId);
    expect(forStudent.map((r) => r.id).toList(), [secondId, firstId]);

    final onlyIjazah = await db.studentAchievementsDao.getAllAchievements(
      type: 'ijazah',
    );
    expect(onlyIjazah.map((r) => r.id).toList(), [secondId]);

    final warsh = await db.studentAchievementsDao.getAllAchievements(
      riwayah: 'ورش عن نافع',
    );
    expect(warsh, hasLength(2));

    final existing = (await db.studentAchievementsDao.getAchievementById(
      firstId,
    ))!;
    final updated = await db.studentAchievementsDao.updateAchievement(
      StudentAchievementsTableCompanion(
        id: Value(existing.id),
        studentId: Value(existing.studentId),
        type: const Value('ijazah'),
        riwayah: const Value('شعبة عن عاصم'),
        achievedDate: Value(existing.achievedDate),
        notes: const Value('محدّث'),
        createdAt: Value(existing.createdAt),
      ),
    );
    expect(updated, isTrue);

    final reloaded = await db.studentAchievementsDao.getAchievementById(
      firstId,
    );
    expect(reloaded?.type, 'ijazah');
    expect(reloaded?.riwayah, 'شعبة عن عاصم');

    final deletedCount = await db.studentAchievementsDao.deleteAchievement(
      secondId,
    );
    expect(deletedCount, 1);
    expect(
      await db.studentAchievementsDao.getAchievementById(secondId),
      isNull,
    );
  });

  test('enforces foreign key constraint on studentId', () async {
    expect(
      () => db.studentAchievementsDao.insertAchievement(
        StudentAchievementsTableCompanion.insert(
          studentId: 9999,
          type: 'khatmah',
          achievedDate: '2026-05-01',
        ),
      ),
      throwsA(isA<SqliteException>()),
    );
  });
}
