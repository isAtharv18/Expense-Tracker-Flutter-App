import 'package:equatable/equatable.dart';

enum ExpenseCategory { food, travel, bills, shopping, other }

class Expense extends Equatable {
  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  @override
  List<Object?> get props => [id, title, amount, category, date];
}