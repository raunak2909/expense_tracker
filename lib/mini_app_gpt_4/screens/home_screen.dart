
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/expense_cubit.dart';
import 'add_expense_screen.dart';
import '../models/expense.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      body: BlocBuilder<ExpenseCubit, ExpenseState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.expenses.isEmpty) {
            return const Center(child: Text('No expenses yet!'));
          }
          return ListView.builder(
            itemCount: state.expenses.length,
            itemBuilder: (context, index) {
              final expense = state.expenses[index];
              return Dismissible(
                key: Key(expense.id.toString()),
                background: Container(color: Colors.red),
                onDismissed: (_) => context.read<ExpenseCubit>().deleteExpense(expense.id!),
                child: ListTile(
                  title: Text(expense.title),
                  subtitle: Text(
                    '${expense.category} • ${expense.date.toLocal().toString().split(" ")[0]}',
                  ),
                  trailing: Text('₹${expense.amount.toStringAsFixed(2)}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
