import 'package:equatable/equatable.dart';
import '../models/expense_model.dart';

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object?> get props => [];
}
class AddExpense extends ExpenseEvent {
  final Expense expense;
  const AddExpense(this.expense);
  @override
  List<Object?> get props => [expense];
}

class DeleteExpense extends ExpenseEvent {
  final String id;
  const DeleteExpense(this.id);
  @override
  List<Object?> get props => [id];
}

class FilterExpenses extends ExpenseEvent {
  final ExpenseCategory? category;
  const FilterExpenses(this.category);
  @override
  List<Object?> get props => [category];
}