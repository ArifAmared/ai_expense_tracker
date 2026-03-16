import '../../domain/entities/expense.dart';

class ExpenseModel extends Expense {
  ExpenseModel({
    int? id,
    required String title,
    required double amount,
    required String category,
    required DateTime date,
  }) : super(
         id: id,
         title: title,
         amount: amount,
         category: category,
         date: date,
       );

  // convert database -> model
  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }

  // convert model -> database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }
}
