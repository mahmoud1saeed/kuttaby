import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/achievements/domain/entities/achievement_type.dart';
import 'package:kuttaby/features/achievements/domain/entities/distinguished_student.dart';
import 'package:kuttaby/features/achievements/domain/entities/riwayah_presets.dart';
import 'package:kuttaby/features/achievements/domain/entities/student_achievement.dart';
import 'package:kuttaby/features/achievements/domain/usecases/get_all_achievements_usecase.dart';
import 'package:kuttaby/features/achievements/domain/usecases/get_distinguished_students_usecase.dart';
import 'package:kuttaby/features/achievements/presentation/cubit/distinguished_students_cubit.dart';
import 'package:kuttaby/features/achievements/presentation/cubit/distinguished_students_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetDistinguished extends Mock
    implements GetDistinguishedStudentsUseCase {}

class _MockGetAll extends Mock implements GetAllAchievementsUseCase {}

void main() {
  late _MockGetDistinguished getDistinguished;
  late _MockGetAll getAll;

  final achievement = StudentAchievement(
    id: 1,
    studentId: 1,
    type: AchievementType.ijazah,
    riwayah: 'رواية خاصة',
    achievedDate: '2026-10-10',
    createdAt: DateTime(2026, 10, 10),
  );
  final student = DistinguishedStudent(
    studentId: 1,
    studentName: 'عمر',
    scheduleId: 1,
    scheduleName: 'صباحي',
    isActive: true,
    achievements: [achievement],
  );

  setUp(() {
    getDistinguished = _MockGetDistinguished();
    getAll = _MockGetAll();
  });

  DistinguishedStudentsCubit buildCubit() => DistinguishedStudentsCubit(
    getDistinguishedStudents: getDistinguished,
    getAllAchievements: getAll,
  );

  blocTest<DistinguishedStudentsCubit, DistinguishedStudentsState>(
    'load populates preset and custom riwayahs alongside students',
    build: () {
      when(() => getAll()).thenAnswer((_) async => Success([achievement]));
      when(() => getDistinguished())
          .thenAnswer((_) async => Success([student]));
      return buildCubit();
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      const DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loading,
      ),
      DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loaded,
        students: [student],
        availableRiwayahs: [...RiwayahPresets.all, 'رواية خاصة'],
      ),
    ],
  );

  blocTest<DistinguishedStudentsCubit, DistinguishedStudentsState>(
    'selectType and selectRiwayah trigger filtered reloads',
    build: () {
      when(() => getDistinguished(type: AchievementType.ijazah))
          .thenAnswer((_) async => Success([student]));
      when(
        () => getDistinguished(
          type: AchievementType.ijazah,
          riwayah: 'رواية خاصة',
        ),
      ).thenAnswer((_) async => const Err(DatabaseFailure('خطأ')));
      return buildCubit();
    },
    act: (cubit) async {
      await cubit.selectType(AchievementType.ijazah);
      await cubit.selectRiwayah('رواية خاصة');
    },
    expect: () => [
      const DistinguishedStudentsState(selectedType: AchievementType.ijazah),
      const DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loading,
        selectedType: AchievementType.ijazah,
      ),
      DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loaded,
        selectedType: AchievementType.ijazah,
        students: [student],
      ),
      DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loaded,
        selectedType: AchievementType.ijazah,
        selectedRiwayah: 'رواية خاصة',
        students: [student],
      ),
      DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.loading,
        selectedType: AchievementType.ijazah,
        selectedRiwayah: 'رواية خاصة',
        students: [student],
      ),
      DistinguishedStudentsState(
        status: DistinguishedStudentsStatus.error,
        selectedType: AchievementType.ijazah,
        selectedRiwayah: 'رواية خاصة',
        students: [student],
        errorMessage: 'خطأ',
      ),
    ],
  );
}
