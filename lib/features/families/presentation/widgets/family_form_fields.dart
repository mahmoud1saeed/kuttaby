import 'package:flutter/material.dart';

class FamilyFormFields extends StatelessWidget {
  const FamilyFormFields({
    required this.nameController,
    required this.phoneController,
    required this.altPhoneController,
    required this.relationController,
    required this.notesController,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController altPhoneController;
  final TextEditingController relationController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'اسم ولي الأمر'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'الاسم مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'رقم الهاتف'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'رقم الهاتف مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: altPhoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'هاتف بديل (اختياري)'),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: relationController,
          decoration: const InputDecoration(labelText: 'صلة القرابة (اختياري)'),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: notesController,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'ملاحظات (اختياري)'),
        ),
      ],
    );
  }
}
