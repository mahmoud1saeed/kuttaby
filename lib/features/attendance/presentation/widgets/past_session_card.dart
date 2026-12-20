import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/session_entity.dart';

class PastSessionCard extends StatelessWidget {
  const PastSessionCard({
    required this.session,
    required this.onTap,
    super.key,
  });

  final SessionEntity session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final canceled = session.isCanceled;
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: canceled
              ? AppColors.secondaryLight
              : AppColors.primaryLight,
          child: Icon(
            canceled ? Icons.event_busy_rounded : Icons.event_available_rounded,
            color: canceled ? AppColors.warning : AppColors.primary,
          ),
        ),
        title: Text(session.date),
        subtitle: Text(
          canceled
              ? (session.cancellationReason == null
                    ? 'حصة ملغاة'
                    : 'ملغاة: ${session.cancellationReason}')
              : 'حصة منعقدة - اضغط للعرض أو التعديل',
        ),
        trailing: const Icon(Icons.chevron_left_rounded),
        onTap: onTap,
      ),
    );
  }
}
