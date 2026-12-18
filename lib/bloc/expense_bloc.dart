import 'package:flutter_bloc/flutter_bloc.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc() : super(const ExpenseState()) {
    on<AddExpense>(_onAddExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<FilterExpenses>(_onFilterExpenses);
  }

  void _onAddExpense(AddExpense event, Emitter<ExpenseState> emit) {
    final updatedList = List.of(state.allExpenses)..insert(0, event.expense);
    emit(state.copyWith(allExpenses: updatedList));
  }

  void _onDeleteExpense(DeleteExpense event, Emitter<ExpenseState> emit) {
    final updatedList =
    state.allExpenses.where((item) => item.id != event.id).toList();
    emit(state.copyWith(allExpenses: updatedList));
  }

  void _onFilterExpenses(FilterExpenses event, Emitter<ExpenseState> emit) {
    if (event.category == null) {
      emit(state.copyWith(clearFilter: true));
    } else {
      emit(state.copyWith(selectedCategory: event.category));
    }
  }
}