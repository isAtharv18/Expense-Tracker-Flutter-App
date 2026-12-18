import 'package:equatable/equatable.dart';
import '../models/expense_model.dart';

class ExpenseState extends Equatable {
  final List<Expense> allExpenses;
  final ExpenseCategory? selectedCategory;

  const ExpenseState({
    this.allExpenses = const [],
    this.selectedCategory,
  });

  double get totalSpent =>
      allExpenses.fold(0.0, (sum, item) => sum + item.amount);

  List<Expense> get visibleExpenses {
    if (selectedCategory == null) return allExpenses;
    return allExpenses
        .where((e) => e.category == selectedCategory)
        .toList();
  }

  ExpenseState copyWith({
    List<Expense>? allExpenses,
    ExpenseCategory? selectedCategory,
    bool clearFilter = false,
  }) {
    return ExpenseState(
      allExpenses: allExpenses ?? this.allExpenses,
      selectedCategory:
      clearFilter ? null : (selectedCategory ?? this.selectedCategory),
    );
  }

  @override
  List<Object?> get props => [allExpenses, selectedCategory];
}