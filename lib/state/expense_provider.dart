import 'package:flutter/material.dart';
import '../data/local/db_helper.dart';
import '../data/models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> expenses = [];
  late var _db;

  Future<void> initDB() async {
    _db = await DBHelper.database();
    fetchExpenses();
  }

  Future<void> addExpense(Expense expense) async {
    await _db.insert("expenses", expense.toMap());
    fetchExpenses();
  }

  Future<void> fetchExpenses() async {
    final data = await _db.query("expenses", orderBy: "id DESC");
    expenses = data.map((e) => Expense.fromMap(e)).toList();
    notifyListeners();
  }

  Future<void> deleteExpense(int id) async {
    await _db.delete("expenses", where: "id=?", whereArgs: [id]);
    fetchExpenses();
  }
}
