import 'package:flutter/material.dart';

import '../../../../core/utils/whatsapp_templates.dart';

class WhatsappTemplateEditorCard extends StatelessWidget {
  const WhatsappTemplateEditorCard({
    required this.type,
    required this.controller,
    required this.onReset,
    super.key,
  });

  final WhatsAppTemplateType type;
  final TextEditingController controller;
  final VoidCallback onReset;

  void _insertPlaceholder(String placeholder) {
    final text = controller.text;
    final selection = controller.selection;
    final start = selection.start >= 0 ? selection.start : text.length;
    final end = selection.end >= 0 ? selection.end : text.length;
    final nextText = text.replaceRange(start, end, placeholder);
    controller.value = TextEditingValue(
      text: nextText,
      selection: TextSelection.collapsed(offset: start + placeholder.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    type.labelAr,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onReset,
                  icon: const Icon(Icons.restore_rounded, size: 18),
                  label: const Text('استعادة الافتراضي'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: 4,
              minLines: 2,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'اكتب نص الرسالة...',
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final ph in WhatsAppTemplates.placeholders)
                  ActionChip(
                    label: Text(ph, style: const TextStyle(fontSize: 12)),
                    onPressed: () => _insertPlaceholder(ph),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
