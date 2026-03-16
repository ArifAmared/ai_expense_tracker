import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/expense.dart';
import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../bloc/expense_state.dart';

class ExpensePage extends StatelessWidget {
  ExpensePage({super.key});

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),

                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Amount"),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    final amount = double.tryParse(amountController.text) ?? 0;

                    final expense = Expense(
                      id: 0,
                      title: titleController.text,
                      amount: amount,
                      category: "General",
                      date: DateTime.now(),
                    );

                    context.read<ExpenseBloc>().add(AddExpenseEvent(expense));

                    titleController.clear();
                    amountController.clear();
                  },
                  child: const Text("Add Expense"),
                ),
              ],
            ),
          ),

          const Divider(),

          Expanded(
            child: BlocBuilder<ExpenseBloc, ExpenseState>(
              builder: (context, state) {
                if (state is ExpenseLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ExpenseLoaded) {
                  final expenses = state.expenses;

                  if (expenses.isEmpty) {
                    return const Center(child: Text("No expenses yet"));
                  }

                  return ListView.builder(
                    itemCount: expenses.length,
                    itemBuilder: (context, index) {
                      final expense = expenses[index];

                      return ListTile(
                        title: Text(expense.title),
                        subtitle: Text("฿ ${expense.amount}"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context.read<ExpenseBloc>().add(
                              DeleteExpenseEvent(expense.id!),
                            );
                          },
                        ),
                      );
                    },
                  );
                }

                return const Center(child: Text("No data"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
