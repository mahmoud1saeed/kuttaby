import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/families/domain/entities/family.dart';
import 'package:kuttaby/features/families/domain/entities/family_with_members.dart';
import 'package:kuttaby/features/families/domain/usecases/assign_student_to_family_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/create_family_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/get_families_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/get_family_by_id_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/merge_families_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/update_family_usecase.dart';
import 'package:kuttaby/features/families/presentation/cubit/families_cubit.dart';
import 'package:kuttaby/features/families/presentation/cubit/families_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetFamilies extends Mock implements GetFamiliesUseCase {}

class _MockGetFamilyById extends Mock implements GetFamilyByIdUseCase {}

class _MockCreateFamily extends Mock implements CreateFamilyUseCase {}

class _MockUpdateFamily extends Mock implements UpdateFamilyUseCase {}

class _MockAssignStudent extends Mock implements AssignStudentToFamilyUseCase {}

class _MockMergeFamilies extends Mock implements MergeFamiliesUseCase {}

void main() {
  late _MockGetFamilies getFamilies;
  late _MockGetFamilyById getFamilyById;
  late _MockCreateFamily createFamily;
  late _MockUpdateFamily updateFamily;
  late _MockAssignStudent assignStudent;
  late _MockMergeFamilies mergeFamilies;

  final item = FamilyWithMembers(
    family: Family(
      id: 1,
      parentName: 'محمد حسن',
      parentPhone: '0111',
      createdAt: DateTime(2026, 1, 1),
    ),
    members: const [],
  );

  setUp(() {
    getFamilies = _MockGetFamilies();
    getFamilyById = _MockGetFamilyById();
    createFamily = _MockCreateFamily();
    updateFamily = _MockUpdateFamily();
    assignStudent = _MockAssignStudent();
    mergeFamilies = _MockMergeFamilies();
  });

  FamiliesCubit buildCubit() => FamiliesCubit(
    getFamilies: getFamilies,
    getFamilyById: getFamilyById,
    createFamily: createFamily,
    updateFamily: updateFamily,
    assignStudent: assignStudent,
    mergeFamilies: mergeFamilies,
  );

  blocTest<FamiliesCubit, FamiliesState>(
    'merges families and reloads list on success',
    build: () {
      when(() => mergeFamilies(sourceFamilyId: 2, targetFamilyId: 1))
          .thenAnswer((_) async => const Success(null));
      when(() => getFamilies()).thenAnswer((_) async => Success([item]));
      return buildCubit();
    },
    act: (cubit) => cubit.mergeFamilies(sourceFamilyId: 2, targetFamilyId: 1),
    expect: () => [
      const FamiliesState(status: FamiliesStatus.loading),
      FamiliesState(status: FamiliesStatus.loaded, families: [item]),
    ],
  );
}
