import 'package:flutter/material.dart';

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
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        minVerticalPadding: 14,
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          child: Icon(
            Icons.menu_book_rounded,
            color: colorScheme.onPrimaryContainer,
          ),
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
