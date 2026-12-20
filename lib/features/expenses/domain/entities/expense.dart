import 'package:equatable/equatable.dart';

import 'expense_category.dart';

class Expense extends Equatable {
  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.notes,
  });

  final int id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final String date;
  final String? notes;

  Expense copyWith({
    int? id,
    String? title,
    double? amount,
    ExpenseCategory? category,
    String? date,
    String? notes,
    bool clearNotes = false,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      notes: clearNotes ? null : (notes ?? this.notes),
    );
  }

  @override
  List<Object?> get props => [id, title, amount, category, date, notes];
}
