import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../../expenses/presentation/cubit/expenses_cubit.dart';
import '../../../expenses/presentation/widgets/expense_form_sheet.dart';
import '../../../expenses/presentation/widgets/expenses_tab_view.dart';
import '../cubit/finance_cubit.dart';
import '../cubit/finance_state.dart';
import '../widgets/finance_kpi_grid.dart';
import '../widgets/month_selector_bar.dart';
import '../widgets/payments_tab_view.dart';

class FinancePage extends StatelessWidget {
  const FinancePage({super.key});

  Future<void> _shiftMonth(
    BuildContext context,
    String current,
    int delta,
  ) async {
    final next = MonthYearHelper.shift(current, delta);
    await context.read<FinanceCubit>().loadMonth(next);
    if (context.mounted) {
      await context.read<ExpensesCubit>().loadMonth(next);
    }
  }

  Future<void> _openAddExpense(BuildContext context, String monthYear) async {
    final expCubit = context.read<ExpensesCubit>();
    final finCubit = context.read<FinanceCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ExpenseFormSheet(
        defaultMonthYear: monthYear,
        onSubmit:
            ({
              required title,
              required amount,
              required category,
              required date,
              notes,
            }) async {
              final err = await expCubit.createExpense(
                title: title,
                amount: amount,
                category: category,
                date: date,
                notes: notes,
              );
              if (err == null) await finCubit.loadMonth(monthYear);
              return err;
            },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: BlocBuilder<FinanceCubit, FinanceState>(
        builder: (context, state) {
          final scheme = Theme.of(context).colorScheme;
          return Scaffold(
            appBar: AppBar(
              title: const Text('الحسابات'),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(54),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Container(
                    height: 42,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TabBar(
                      tabs: [
                        Tab(text: 'الاشتراكات والمتأخرات'),
                        Tab(text: 'المصروفات'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            floatingActionButton: FloatingActionButton.extended(
              heroTag: 'finance_expenses_fab',
              onPressed: () => _openAddExpense(context, state.monthYear),
              icon: const Icon(Icons.add),
              label: const Text('إضافة مصروف'),
            ),
            body: Column(
              children: [
                MonthSelectorBar(
                  monthYear: state.monthYear,
                  onPrevious: () => _shiftMonth(context, state.monthYear, -1),
                  onNext: () => _shiftMonth(context, state.monthYear, 1),
                ),
                if (state.overview != null) ...[
                  FinanceKpiGrid(overview: state.overview!),
                  const SizedBox(height: 8),
                ],
                Expanded(
                  child: state.status == FinanceStatus.loading
                      ? const Center(child: CircularProgressIndicator())
                      : state.status == FinanceStatus.error
                      ? Center(child: Text(state.errorMessage ?? 'حدث خطأ'))
                      : TabBarView(
                          children: [
                            PaymentsTabView(state: state),
                            ExpensesTabView(
                              monthYear: state.monthYear,
                              onDataChanged: () => context
                                  .read<FinanceCubit>()
                                  .loadMonth(state.monthYear),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
