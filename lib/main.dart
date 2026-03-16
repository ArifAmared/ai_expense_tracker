import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/expense/data/datasource/expense_local_datasource.dart';
import 'features/expense/data/repositories/expense_repository_impl.dart';

import 'features/expense/domain/usecases/add_expense.dart';
import 'features/expense/domain/usecases/get_expenses.dart';
import 'features/expense/domain/usecases/delete_expense.dart';

import 'features/expense/presentation/bloc/expense_bloc.dart';
import 'features/expense/presentation/bloc/expense_event.dart';

import 'features/expense/presentation/pages/expense_page.dart';

void main() {
  final datasource = ExpenseLocalDatasource();

  final repository = ExpenseRepositoryImpl(datasource);

  final addExpense = AddExpense(repository);
  final getExpenses = GetExpenses(repository);
  final deleteExpense = DeleteExpense(repository);

  runApp(
    MyApp(
      addExpense: addExpense,
      getExpenses: getExpenses,
      deleteExpense: deleteExpense,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AddExpense addExpense;
  final GetExpenses getExpenses;
  final DeleteExpense deleteExpense;

  const MyApp({
    super.key,
    required this.addExpense,
    required this.getExpenses,
    required this.deleteExpense,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => ExpenseBloc(
          addExpense: addExpense,
          getExpenses: getExpenses,
          deleteExpense: deleteExpense,
        )..add(LoadExpenses()),
        child: ExpensePage(),
      ),
    );
  }
}
