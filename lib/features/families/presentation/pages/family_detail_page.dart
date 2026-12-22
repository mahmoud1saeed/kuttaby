import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../payments/presentation/widgets/family_payments_section.dart';
import '../../domain/entities/family.dart';
import '../cubit/families_cubit.dart';
import '../cubit/families_state.dart';
import '../widgets/family_add_student_actions.dart';
import '../widgets/family_detail_dialogs.dart';
import '../widgets/family_form_sheet.dart';
import '../widgets/family_info_card.dart';
import '../widgets/family_siblings_list.dart';
import '../widgets/family_whatsapp_action.dart';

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
              discountType,
              discountValue,
              notes,
            }) => cubit.updateFamily(
              family.copyWith(
                parentName: parentName,
                parentPhone: parentPhone,
                alternativePhone: alternativePhone,
                relationship: relationship,
                discountType: discountType,
                discountValue: discountValue,
                clearDiscount: discountType == null,
                notes: notes,
              ),
            ),
      ),
    );
  }

  Future<void> _unlink(BuildContext context, int studentId, String name) async {
    final ok = await FamilyDetailDialogs.confirmUnlink(context, name);
    if (ok && context.mounted) {
      await context.read<FamiliesCubit>().unlinkStudent(
        studentId: studentId,
        familyId: familyId,
      );
    }
  }

  Future<void> _deleteFamily(BuildContext context, Family family) async {
    final ok = await FamilyDetailDialogs.confirmDeleteFamily(context, family);
    if (!ok || !context.mounted) return;
    final error = await context.read<FamiliesCubit>().deleteFamily(family.id);
    if (!context.mounted) return;
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    context.pop();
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
              if (item != null) ...[
                IconButton(
                  tooltip: 'تعديل العائلة',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _openEdit(context, item.family),
                ),
                IconButton(
                  tooltip: 'حذف العائلة',
                  icon: const Icon(Icons.delete_outline_rounded),
                  onPressed: () => _deleteFamily(context, item.family),
                ),
              ],
            ],
          ),
          body: state.status == FamiliesStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : item == null
              ? Center(child: Text(state.errorMessage ?? 'العائلة غير موجودة'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    FamilyInfoCard(
                      family: item.family,
                      onWhatsApp: () => sendFamilyWhatsApp(context, item),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'الأبناء والإخوات (${item.members.length})',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => showFamilyAddStudentSheet(
                            context,
                            familyId: item.family.id,
                          ),
                          icon: const Icon(Icons.person_add_alt_1_rounded),
                          label: const Text('إضافة / ربط'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    FamilySiblingsList(
                      members: item.members,
                      onMemberTap: (m) => context.pushNamed(
                        AppRoutes.studentProfileName,
                        pathParameters: {'studentId': m.studentId.toString()},
                      ),
                      onUnlinkMember: (m) =>
                          _unlink(context, m.studentId, m.studentName),
                    ),
                    const SizedBox(height: 20),
                    FamilyPaymentsSection(familyId: item.family.id),
                  ],
                ),
        );
      },
    );
  }
}
