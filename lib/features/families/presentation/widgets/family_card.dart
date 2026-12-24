import 'package:flutter/material.dart';

import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../domain/entities/family_with_members.dart';

class FamilyCard extends StatelessWidget {
  const FamilyCard({required this.item, required this.onTap, super.key});

  final FamilyWithMembers item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(
                      Icons.family_restroom_rounded,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.family.parentName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          item.family.parentPhone,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'رسالة واتساب',
                    icon: Icon(Icons.chat_outlined, color: scheme.primary),
                    onPressed: () =>
                        WhatsAppActionHelper.showTemplatePickerAndSend(
                          context: context,
                          phone: item.family.parentPhone,
                          studentName: item.members
                              .map((m) => m.studentName)
                              .join('، '),
                          siblingsSummary: item.members
                              .map((m) => '- ${m.studentName}')
                              .join('\n'),
                          types: const [
                            WhatsAppTemplateType.monthlySummaryFamily,
                            WhatsAppTemplateType.paymentReminder,
                            WhatsAppTemplateType.absenceNotice,
                          ],
                        ),
                  ),
                  Chip(
                    label: Text(
                      '${item.members.length} أبناء',
                      style: TextStyle(color: scheme.primary, fontSize: 12),
                    ),
                    backgroundColor: scheme.primaryContainer,
                    side: BorderSide.none,
                  ),
                ],
              ),
              if (item.members.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: item.members
                      .map(
                        (m) => Chip(
                          label: Text(
                            '${m.studentName} (${m.scheduleName})',
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurface,
                            ),
                          ),
                          backgroundColor: scheme.surfaceContainerHigh,
                          side: BorderSide.none,
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
