import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/payment_plans/domain/entities/payment_plan.dart';
import 'package:kuttaby/features/payment_plans/domain/repositories/payment_plans_repository.dart';
import 'package:kuttaby/features/payment_plans/domain/usecases/create_payment_plan_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlansRepo extends Mock implements PaymentPlansRepository {}

void main() {
  late _MockPlansRepo repo;
  late CreatePaymentPlanUseCase createPlan;

  setUp(() {
    repo = _MockPlansRepo();
    createPlan = CreatePaymentPlanUseCase(repo);
  });

  test('rejects empty name and negative amount', () async {
    final r1 = await createPlan(name: '   ', defaultAmount: 100);
    expect(r1.failureOrNull, isA<ValidationFailure>());

    final r2 = await createPlan(name: 'شهري', defaultAmount: -10);
    expect(r2.failureOrNull, isA<ValidationFailure>());
  });

  test('rejects invalid daysPerWeek and creates valid plan', () async {
    final badDays = await createPlan(
      name: 'مكثف',
      defaultAmount: 200,
      daysPerWeek: 9,
    );
    expect(badDays.failureOrNull, isA<ValidationFailure>());

    when(
      () => repo.createPlan(
        name: '3 أيام',
        defaultAmount: 150,
        daysPerWeek: 3,
        description: null,
      ),
    ).thenAnswer(
      (_) async => const Success(
        PaymentPlan(id: 1, name: '3 أيام', defaultAmount: 150, daysPerWeek: 3),
      ),
    );
    final ok = await createPlan(
      name: ' 3 أيام ',
      defaultAmount: 150,
      daysPerWeek: 3,
    );
    expect(ok.isSuccess, isTrue);
  });
}
