import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasource/expense_local_datasource.dart';
import '../models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDatasource localDatasource;

  ExpenseRepositoryImpl(this.localDatasource);

  @override
  Future<void> addExpense(Expense expense) async {
    final model = ExpenseModel(
      id: expense.id,
      title: expense.title,
      amount: expense.amount,
      category: expense.category,
      date: expense.date,
    );

    await localDatasource.insertExpense(model);
  }

  @override
  Future<void> deleteExpense(int id) async {
    await localDatasource.deleteExpense(id);
  }

  @override
  Future<List<Expense>> getExpenses() async {
    final models = await localDatasource.getExpenses();

    return models
        .map(
          (e) => Expense(
            id: e.id,
            title: e.title,
            amount: e.amount,
            category: e.category,
            date: e.date,
          ),
        )
        .toList();
  }
}
