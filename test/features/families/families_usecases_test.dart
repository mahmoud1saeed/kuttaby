import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/families/domain/entities/family.dart';
import 'package:kuttaby/features/families/domain/repositories/families_repository.dart';
import 'package:kuttaby/features/families/domain/usecases/create_family_usecase.dart';
import 'package:kuttaby/features/families/domain/usecases/merge_families_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockFamiliesRepository extends Mock implements FamiliesRepository {}

void main() {
  late _MockFamiliesRepository repository;
  late CreateFamilyUseCase createFamily;
  late MergeFamiliesUseCase mergeFamilies;

  final now = DateTime(2026, 1, 1);

  setUp(() {
    repository = _MockFamiliesRepository();
    createFamily = CreateFamilyUseCase(repository);
    mergeFamilies = MergeFamiliesUseCase(repository);
  });

  test('createFamily rejects empty parent name', () async {
    final result = await createFamily(parentName: ' ', parentPhone: '0100');
    expect(result.failureOrNull, isA<ValidationFailure>());
  });

  test('createFamily rejects empty parent phone', () async {
    final result = await createFamily(parentName: 'أحمد', parentPhone: '');
    expect(result.failureOrNull, isA<ValidationFailure>());
  });

  test('createFamily trims values before saving', () async {
    final expected = Family(
      id: 1,
      parentName: 'أحمد علي',
      parentPhone: '01001234567',
      createdAt: now,
    );
    when(
      () => repository.createFamily(
        parentName: 'أحمد علي',
        parentPhone: '01001234567',
        alternativePhone: null,
        relationship: null,
        notes: null,
      ),
    ).thenAnswer((_) async => Success(expected));

    final result = await createFamily(
      parentName: '  أحمد علي ',
      parentPhone: ' 01001234567 ',
    );
    expect(result.dataOrNull, expected);
  });

  test('mergeFamilies rejects merging a family into itself', () async {
    final result = await mergeFamilies(sourceFamilyId: 5, targetFamilyId: 5);
    expect(result.failureOrNull, isA<ValidationFailure>());
    verifyNever(
      () => repository.mergeFamilies(
        sourceFamilyId: any(named: 'sourceFamilyId'),
        targetFamilyId: any(named: 'targetFamilyId'),
      ),
    );
  });

  test('mergeFamilies delegates distinct IDs to repository', () async {
    when(() => repository.mergeFamilies(sourceFamilyId: 2, targetFamilyId: 1))
        .thenAnswer((_) async => const Success(null));

    final result = await mergeFamilies(sourceFamilyId: 2, targetFamilyId: 1);
    expect(result.isSuccess, isTrue);
  });
}
