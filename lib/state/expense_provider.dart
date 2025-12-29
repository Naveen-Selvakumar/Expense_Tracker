import 'package:flutter/material.dart';
import '../data/local/db_helper.dart';
import '../data/models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> expenses = [];
  int _idCounter = 1;

  Future<void> initDB() async {
    await fetchExpenses();
  }

  Future<void> addExpense(Expense expense) async {
    expense.id = _idCounter++;
    expenses.add(expense);
    await DBHelper.saveExpenses(expenses);
    notifyListeners();
  }

  Future<void> fetchExpenses() async {
    expenses = await DBHelper.getExpenses();
    if (expenses.isNotEmpty) {
      _idCounter = expenses.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    }
    notifyListeners();
  }

  Future<void> deleteExpense(int id) async {
    expenses.removeWhere((e) => e.id == id);
    await DBHelper.saveExpenses(expenses);
    notifyListeners();
  }
}
