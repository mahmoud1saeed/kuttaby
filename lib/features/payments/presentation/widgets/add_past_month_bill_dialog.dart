import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';

class AddPastMonthBillDialog extends StatefulWidget {
  const AddPastMonthBillDialog({super.key});

  @override
  State<AddPastMonthBillDialog> createState() => _AddPastMonthBillDialogState();
}

class _AddPastMonthBillDialogState extends State<AddPastMonthBillDialog> {
  static const List<String> _months = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  late final int _maxYear;
  late final List<int> _years;
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _maxYear = now.year;
    _years = [for (var y = _maxYear; y >= 2015; y--) y];
    final prev = MonthYearHelper.shift(MonthYearHelper.current(), -1);
    final parts = prev.split('-');
    _selectedYear = int.tryParse(parts[0]) ?? now.year;
    _selectedMonth = int.tryParse(parts[1]) ?? now.month;
    if (!_years.contains(_selectedYear)) {
      _selectedYear = _maxYear;
    }
  }

  String get _monthYear {
    final m = _selectedMonth.toString().padLeft(2, '0');
    return '$_selectedYear-$m';
  }

  @override
  Widget build(BuildContext context) {
    final menuBg = Theme.of(context).colorScheme.surfaceContainerHigh;
    final menuRadius = BorderRadius.circular(16);
    return AlertDialog(
      title: const Text('إضافة فاتورة شهر سابق'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<int>(
            initialValue: _selectedMonth,
            isExpanded: true,
            borderRadius: menuRadius,
            dropdownColor: menuBg,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(labelText: 'الشهر'),
            items: [
              for (var i = 1; i <= 12; i++)
                DropdownMenuItem(value: i, child: Text(_months[i - 1])),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _selectedMonth = v);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _selectedYear,
            isExpanded: true,
            borderRadius: menuRadius,
            dropdownColor: menuBg,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(labelText: 'السنة'),
            items: [
              for (final y in _years)
                DropdownMenuItem(value: y, child: Text('$y')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _selectedYear = v);
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_monthYear),
          child: const Text('إضافة'),
        ),
      ],
    );
  }
}
