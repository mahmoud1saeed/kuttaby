import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/expenses/domain/entities/expense.dart';
import 'package:kuttaby/features/expenses/domain/entities/expense_category.dart';
import 'package:kuttaby/features/expenses/domain/repositories/expenses_repository.dart';
import 'package:kuttaby/features/expenses/domain/usecases/create_expense_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockExpensesRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockExpensesRepo repo;
  late CreateExpenseUseCase createExpense;

  setUp(() {
    repo = _MockExpensesRepo();
    createExpense = CreateExpenseUseCase(repo);
  });

  test('validates title, amount, and ISO date format', () async {
    final noTitle = await createExpense(
      title: ' ',
      amount: 50,
      category: ExpenseCategory.rent,
      date: '2026-12-01',
    );
    expect(noTitle.failureOrNull, isA<ValidationFailure>());

    final zeroAmt = await createExpense(
      title: 'إيجار',
      amount: 0,
      category: ExpenseCategory.rent,
      date: '2026-12-01',
    );
    expect(zeroAmt.failureOrNull, isA<ValidationFailure>());

    final badDate = await createExpense(
      title: 'إيجار',
      amount: 500,
      category: ExpenseCategory.rent,
      date: '2026/12/01',
    );
    expect(badDate.failureOrNull, isA<ValidationFailure>());
  });

  test('creates valid expense with rounded amount', () async {
    when(
      () => repo.createExpense(
        title: 'مصاحف',
        amount: 120.5,
        category: ExpenseCategory.mushafs,
        date: '2026-12-10',
        notes: null,
      ),
    ).thenAnswer(
      (_) async => const Success(
        Expense(
          id: 1,
          title: 'مصاحف',
          amount: 120.5,
          category: ExpenseCategory.mushafs,
          date: '2026-12-10',
        ),
      ),
    );
    final res = await createExpense(
      title: ' مصاحف ',
      amount: 120.504,
      category: ExpenseCategory.mushafs,
      date: '2026-12-10',
    );
    expect(res.isSuccess, isTrue);
  });
}
