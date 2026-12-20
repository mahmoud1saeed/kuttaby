import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/family.dart';
import '../cubit/families_cubit.dart';
import '../cubit/families_state.dart';
import '../widgets/family_form_sheet.dart';
import '../widgets/family_siblings_list.dart';

class FamilyDetailPage extends StatelessWidget {
  const FamilyDetailPage({required this.familyId, super.key});

  final int familyId;

  Future<void> _openEdit(BuildContext context, Family family) async {
    final cubit = context.read<FamiliesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FamilyFormSheet(
        initialFamily: family,
        onSubmit:
            ({
              required parentName,
              required parentPhone,
              alternativePhone,
              relationship,
              notes,
            }) => cubit.updateFamily(
              family.copyWith(
                parentName: parentName,
                parentPhone: parentPhone,
                alternativePhone: alternativePhone,
                relationship: relationship,
                notes: notes,
              ),
            ),
      ),
    );
  }

  Future<void> _confirmUnlink(
    BuildContext context,
    int studentId,
    String studentName,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('فك ربط الطالب'),
        content: Text('هل تريد إزالة "$studentName" من هذه العائلة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('فك الربط'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<FamiliesCubit>().unlinkStudent(
        studentId: studentId,
        familyId: familyId,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FamiliesCubit, FamiliesState>(
      builder: (context, state) {
        final item = state.selectedFamily;
        return Scaffold(
          appBar: AppBar(
            title: Text(item?.family.parentName ?? 'تفاصيل العائلة'),
            actions: [
              if (item != null)
                IconButton(
                  tooltip: 'تعديل العائلة',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _openEdit(context, item.family),
                ),
            ],
          ),
          body: state.status == FamiliesStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : item == null
              ? Center(child: Text(state.errorMessage ?? 'العائلة غير موجودة'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.family.parentPhone,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            if (item.family.alternativePhone?.isNotEmpty ??
                                false)
                              Text(
                                'هاتف بديل: ${item.family.alternativePhone}',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            if (item.family.relationship?.isNotEmpty ?? false)
                              Text('صلة القرابة: ${item.family.relationship}'),
                            if (item.family.notes?.isNotEmpty ?? false) ...[
                              const SizedBox(height: 8),
                              Text(item.family.notes!),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'الأبناء والإخوات (${item.members.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    FamilySiblingsList(
                      members: item.members,
                      onMemberTap: (m) => context.pushNamed(
                        AppRoutes.studentProfileName,
                        pathParameters: {'studentId': m.studentId.toString()},
                      ),
                      onUnlinkMember: (m) =>
                          _confirmUnlink(context, m.studentId, m.studentName),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
