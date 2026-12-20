import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/achievements/domain/entities/achievement_type.dart';
import 'package:kuttaby/features/achievements/domain/entities/student_achievement.dart';
import 'package:kuttaby/features/achievements/domain/usecases/add_achievement_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/delete_achievement_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/get_student_achievements_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/update_achievement_usecase.dart';
import 'package:kuttaby/features/achievements/presentation/cubit/student_achievements_cubit.dart';
import 'package:kuttaby/features/achievements/presentation/cubit/student_achievements_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGet extends Mock implements GetStudentAchievementsUseCase {}

class _MockAdd extends Mock implements AddAchievementUseCase {}

class _MockUpdate extends Mock implements UpdateAchievementUseCase {}

class _MockDelete extends Mock implements DeleteAchievementUseCase {}

void main() {
  late _MockGet getAchievements;
  late _MockAdd addAchievement;
  late _MockUpdate updateAchievement;
  late _MockDelete deleteAchievement;

  final sample = StudentAchievement(
    id: 1,
    studentId: 7,
    type: AchievementType.ijazah,
    riwayah: 'حفص عن عاصم',
    achievedDate: '2026-12-01',
    createdAt: DateTime(2026, 12, 1),
  );

  setUp(() {
    getAchievements = _MockGet();
    addAchievement = _MockAdd();
    updateAchievement = _MockUpdate();
    deleteAchievement = _MockDelete();
  });

  StudentAchievementsCubit buildCubit() => StudentAchievementsCubit(
    getStudentAchievements: getAchievements,
    addAchievement: addAchievement,
    updateAchievement: updateAchievement,
    deleteAchievement: deleteAchievement,
  );

  blocTest<StudentAchievementsCubit, StudentAchievementsState>(
    'loadAchievements emits loading then loaded',
    build: () {
      when(() => getAchievements(7)).thenAnswer((_) async => Success([sample]));
      return buildCubit();
    },
    act: (cubit) => cubit.loadAchievements(7),
    expect: () => [
      const StudentAchievementsState(status: StudentAchievementsStatus.loading),
      StudentAchievementsState(
        status: StudentAchievementsStatus.loaded,
        achievements: [sample],
      ),
    ],
  );

  test('add/update/delete reload list on success and return error', () async {
    when(
      () => addAchievement(
        studentId: 7,
        type: AchievementType.khatmah,
        achievedDate: '2026-12-20',
      ),
    ).thenAnswer((_) async => Success(sample));
    when(() => getAchievements(7)).thenAnswer((_) async => Success([sample]));
    when(
      () => updateAchievement(sample),
    ).thenAnswer((_) async => const Err(ValidationFailure('تاريخ غير صالح')));
    when(() => deleteAchievement(1))
        .thenAnswer((_) async => const Success(null));

    final cubit = buildCubit();
    final addErr = await cubit.addAchievement(
      studentId: 7,
      type: AchievementType.khatmah,
      achievedDate: '2026-12-20',
    );
    expect(addErr, isNull);

    final updateErr = await cubit.updateAchievement(sample);
    expect(updateErr, 'تاريخ غير صالح');

    final deleteErr = await cubit.deleteAchievement(
      studentId: 7,
      achievementId: 1,
    );
    expect(deleteErr, isNull);
    verify(() => getAchievements(7)).called(2);
    await cubit.close();
  });
}
