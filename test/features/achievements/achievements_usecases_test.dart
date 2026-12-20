import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/features/achievements/data/datasources/achievements_local_datasource.dart';
import 'package:kuttaby/features/achievements/data/repositories/achievements_repository_impl.dart';
import 'package:kuttaby/features/achievements/domain/entities/achievement_type.dart';
import 'package:kuttaby/features/achievements/domain/usecases/add_achievement_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/delete_achievement_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/get_distinguished_students_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/get_student_achievements_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/update_achievement_usecase.dart';

void main() {
  late AppDatabase db;
  late AddAchievementUseCase addAchievement;
  late UpdateAchievementUseCase updateAchievement;
  late DeleteAchievementUseCase deleteAchievement;
  late GetStudentAchievementsUseCase getStudentAchievements;
  late GetDistinguishedStudentsUseCase getDistinguished;
  late int ahmedId;
  late int bilalId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final repo = AchievementsRepositoryImpl(
      AchievementsLocalDataSource(
        db.studentAchievementsDao,
        db.studentsDao,
        db.schedulesDao,
      ),
    );
    addAchievement = AddAchievementUseCase(repo);
    updateAchievement = UpdateAchievementUseCase(repo);
    deleteAchievement = DeleteAchievementUseCase(repo);
    getStudentAchievements = GetStudentAchievementsUseCase(repo);
    getDistinguished = GetDistinguishedStudentsUseCase(repo);

    final scheduleId = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'مسائي',
        category: 'boys',
        days: 'الأحد',
        startTime: '16:00',
        endTime: '18:00',
      ),
    );
    ahmedId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'أحمد',
        scheduleId: Value(scheduleId),
      ),
    );
    bilalId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'بلال',
        scheduleId: Value(scheduleId),
      ),
    );
  });

  tearDown(() async => db.close());

  test('validates date and normalizes blank riwayah and notes', () async {
    final invalid = await addAchievement(
      studentId: ahmedId,
      type: AchievementType.khatmah,
      achievedDate: '20-12-2026',
    );
    expect(invalid.failureOrNull, isA<ValidationFailure>());

    final created = await addAchievement(
      studentId: ahmedId,
      type: AchievementType.khatmah,
      achievedDate: '2026-12-01',
      riwayah: '   ',
      notes: '',
    );
    expect(created.dataOrNull?.riwayah, isNull);
    expect(created.dataOrNull?.notes, isNull);
    expect(created.dataOrNull?.badgeText, 'خاتم');
  });

  test('supports multi-achievement CRUD and distinguished filters', () async {
    final a1 = (await addAchievement(
      studentId: ahmedId,
      type: AchievementType.khatmah,
      achievedDate: '2026-01-10',
      riwayah: 'حفص عن عاصم',
    )).dataOrNull!;
    final a2 = (await addAchievement(
      studentId: ahmedId,
      type: AchievementType.ijazah,
      achievedDate: '2026-06-15',
      riwayah: 'رواية مخصصة',
    )).dataOrNull!;
    await addAchievement(
      studentId: bilalId,
      type: AchievementType.khatmah,
      achievedDate: '2026-04-01',
      riwayah: 'ورش عن نافع',
    );

    final updated = await updateAchievement(
      a1.copyWith(type: AchievementType.ijazah, notes: 'تمت الإجازة'),
    );
    expect(updated.dataOrNull?.type, AchievementType.ijazah);

    final allIjazah = (await getDistinguished(type: AchievementType.ijazah))
        .dataOrNull!;
    expect(allIjazah, hasLength(1));
    expect(allIjazah.first.studentId, ahmedId);
    expect(allIjazah.first.achievements, hasLength(2));

    final customOnly = (await getDistinguished(riwayah: 'رواية مخصصة'))
        .dataOrNull!;
    expect(customOnly.map((e) => e.studentId).toList(), [ahmedId]);

    expect((await deleteAchievement(a2.id)).isSuccess, isTrue);
    final remaining = (await getStudentAchievements(ahmedId)).dataOrNull!;
    expect(remaining, hasLength(1));
  });
}
