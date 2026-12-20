import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class KuttabInfoTile extends StatelessWidget {
  const KuttabInfoTile({
    required this.kuttabName,
    required this.onEdit,
    super.key,
  });

  final String kuttabName;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minVerticalPadding: 14,
        leading: const CircleAvatar(
          backgroundColor: AppColors.primaryLight,
          child: Icon(Icons.menu_book_rounded, color: AppColors.primary),
        ),
        title: const Text('اسم الكُتّاب'),
        subtitle: Text(kuttabName),
        trailing: IconButton(
          tooltip: 'تعديل اسم الكُتّاب',
          icon: const Icon(Icons.edit_outlined),
          onPressed: onEdit,
        ),
      ),
    );
  }
}
