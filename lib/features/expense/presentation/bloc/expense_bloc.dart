import 'package:flutter_bloc/flutter_bloc.dart';
import 'expense_event.dart';
import 'expense_state.dart';

import '../../domain/usecases/add_expense.dart';
import '../../domain/usecases/get_expenses.dart';
import '../../domain/usecases/delete_expense.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final AddExpense addExpense;
  final GetExpenses getExpenses;
  final DeleteExpense deleteExpense;

  ExpenseBloc({
    required this.addExpense,
    required this.getExpenses,
    required this.deleteExpense,
  }) : super(ExpenseInitial()) {
    on<LoadExpenses>((event, emit) async {
      emit(ExpenseLoading());

      try {
        final expenses = await getExpenses();
        emit(ExpenseLoaded(expenses));
      } catch (e) {
        print(e);
      }
    });

    on<AddExpenseEvent>((event, emit) async {
      try {
        await addExpense(event.expense);

        final expenses = await getExpenses();

        emit(ExpenseLoaded(expenses));
      } catch (e) {
        print(e);
      }
    });

    on<DeleteExpenseEvent>((event, emit) async {
      try {
        await deleteExpense(event.id);

        final expenses = await getExpenses();

        emit(ExpenseLoaded(expenses));
      } catch (e) {
        print(e);
      }
    });
  }
}
