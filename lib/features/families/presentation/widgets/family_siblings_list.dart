import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/family_with_members.dart';

class FamilySiblingsList extends StatelessWidget {
  const FamilySiblingsList({
    required this.members,
    required this.onMemberTap,
    required this.onUnlinkMember,
    super.key,
  });

  final List<FamilyMember> members;
  final ValueChanged<FamilyMember> onMemberTap;
  final ValueChanged<FamilyMember> onUnlinkMember;

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('لا يوجد طلاب مرتبطون بهذه العائلة حاليًا.'),
        ),
      );
    }

    return Column(
      children: members
          .map(
            (member) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  minVerticalPadding: 12,
                  onTap: () => onMemberTap(member),
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(Icons.person_outline, color: AppColors.primary),
                  ),
                  title: Text(member.studentName),
                  subtitle: Text(
                    member.isActive
                        ? member.scheduleName
                        : '${member.scheduleName} • مؤرشف',
                  ),
                  trailing: IconButton(
                    tooltip: 'فك الربط',
                    icon: const Icon(Icons.link_off_rounded),
                    onPressed: () => onUnlinkMember(member),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
