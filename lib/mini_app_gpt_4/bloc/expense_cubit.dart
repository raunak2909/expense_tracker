
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/expense.dart';
import '../database/db_helper.dart';

class ExpenseState {
  final List<Expense> expenses;
  final bool isLoading;

  ExpenseState({required this.expenses, this.isLoading = false});
}

class ExpenseCubit extends Cubit<ExpenseState> {
  final DBHelper dbHelper;

  ExpenseCubit(this.dbHelper) : super(ExpenseState(expenses: []));

  void loadExpenses() async {
    emit(ExpenseState(expenses: state.expenses, isLoading: true));
    final data = await dbHelper.fetchExpenses();
    emit(ExpenseState(expenses: data));
  }

  void addExpense(Expense expense) async {
    await dbHelper.insertExpense(expense);
    loadExpenses();
  }

  void deleteExpense(int id) async {
    await dbHelper.deleteExpense(id);
    loadExpenses();
  }
}
