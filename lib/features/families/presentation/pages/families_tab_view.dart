import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../cubit/families_cubit.dart';
import '../cubit/families_state.dart';
import '../widgets/family_card.dart';
import '../widgets/family_form_sheet.dart';
import '../widgets/merge_families_dialog.dart';

class FamiliesTabView extends StatelessWidget {
  const FamiliesTabView({super.key});

  Future<void> _openCreateFamily(BuildContext context) async {
    final cubit = context.read<FamiliesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FamilyFormSheet(
        onSubmit:
            ({
              required parentName,
              required parentPhone,
              alternativePhone,
              relationship,
              discountType,
              discountValue,
              notes,
            }) => cubit.createFamily(
              parentName: parentName,
              parentPhone: parentPhone,
              alternativePhone: alternativePhone,
              relationship: relationship,
              discountType: discountType,
              discountValue: discountValue,
              notes: notes,
            ),
      ),
    );
  }

  Future<void> _openMergeDialog(
    BuildContext context,
    FamiliesState state,
  ) async {
    final result = await showDialog<(int, int)>(
      context: context,
      builder: (_) => MergeFamiliesDialog(families: state.families),
    );
    if (result == null || !context.mounted) return;
    final error = await context.read<FamiliesCubit>().mergeFamilies(
      sourceFamilyId: result.$1,
      targetFamilyId: result.$2,
    );
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FamiliesCubit, FamiliesState>(
      builder: (context, state) {
        if (state.status == FamiliesStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == FamiliesStatus.error) {
          return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
        }
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _openCreateFamily(context),
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة عائلة'),
                    ),
                  ),
                  if (state.families.length >= 2) ...[
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () => _openMergeDialog(context, state),
                      icon: const Icon(Icons.merge_type_rounded),
                      label: const Text('دمج'),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: state.families.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'لا توجد عائلات مسجلة بعد. أضف عائلة لربط الإخوات.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: () =>
                          context.read<FamiliesCubit>().loadFamilies(),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                        itemCount: state.families.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = state.families[index];
                          return FamilyCard(
                            item: item,
                            onTap: () async {
                              await context.pushNamed(
                                AppRoutes.familyDetailName,
                                pathParameters: {
                                  'familyId': item.family.id.toString(),
                                },
                              );
                              if (context.mounted) {
                                await context
                                    .read<FamiliesCubit>()
                                    .loadFamilies();
                              }
                            },
                          );
                        },
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
