import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/payment_plan.dart';
import '../cubit/payment_plans_cubit.dart';
import '../cubit/payment_plans_state.dart';
import '../widgets/payment_plan_card.dart';
import '../widgets/payment_plan_form_sheet.dart';

class PaymentPlansPage extends StatelessWidget {
  const PaymentPlansPage({super.key});

  Future<void> _openForm(BuildContext context, [PaymentPlan? existing]) async {
    final cubit = context.read<PaymentPlansCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PaymentPlanFormSheet(
        initialPlan: existing,
        onSubmit:
            ({
              required name,
              required defaultAmount,
              daysPerWeek,
              description,
            }) {
              if (existing == null) {
                return cubit.createPlan(
                  name: name,
                  defaultAmount: defaultAmount,
                  daysPerWeek: daysPerWeek,
                  description: description,
                );
              }
              return cubit.updatePlan(
                existing.copyWith(
                  name: name,
                  defaultAmount: defaultAmount,
                  daysPerWeek: daysPerWeek,
                  clearDaysPerWeek: daysPerWeek == null,
                  description: description,
                  clearDescription:
                      description == null || description.trim().isEmpty,
                ),
              );
            },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, PaymentPlan plan) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('حذف الباقة نهائيًا'),
        content: Text(
          'سيتم حذف باقة "${plan.name}" وفك ارتباطها بالطلاب الحاليين مع الحفاظ على جميع الفواتير السابقة كما هي.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final err = await context.read<PaymentPlansCubit>().deletePlan(plan.id);
    if (err != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('باقات الاشتراك')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'payment_plans_fab',
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('إضافة باقة'),
      ),
      body: BlocBuilder<PaymentPlansCubit, PaymentPlansState>(
        builder: (context, state) {
          if (state.status == PaymentPlansStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == PaymentPlansStatus.error) {
            return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
          }
          if (state.plans.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'لا توجد باقات اشتراك بعد. أضف باقة شهرية أو 3 أيام أسبوعيًا.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<PaymentPlansCubit>().loadPlans(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              itemCount: state.plans.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final plan = state.plans[index];
                return PaymentPlanCard(
                  plan: plan,
                  onEdit: () => _openForm(context, plan),
                  onToggleActive: () =>
                      context.read<PaymentPlansCubit>().toggleActive(plan),
                  onDelete: () => _confirmDelete(context, plan),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
