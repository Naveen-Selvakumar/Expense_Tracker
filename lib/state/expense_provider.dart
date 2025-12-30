import 'package:flutter/material.dart';
import '../data/local/db_helper.dart';
import '../data/models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> expenses = [];
  late var db;

  Future<void> init() async {
    db = await DBHelper.getDB();
    fetchExpenses();
  }

  Future<void> fetchExpenses() async {
    final data = await db.query("expenses", orderBy: "id DESC");
    expenses = data.map((e) => Expense.fromMap(e)).toList();
    notifyListeners();
  }

  Future<void> addExpense(Expense e) async {
    await db.insert("expenses", e.toMap());
    fetchExpenses();
  }

  Future<void> updateExpense(Expense e) async {
    await db.update("expenses", e.toMap(), where: "id=?", whereArgs: [e.id]);
    fetchExpenses();
  }

  Future<void> deleteExpense(int id) async {
    await db.delete("expenses", where: "id=?", whereArgs: [id]);
    fetchExpenses();
  }
}
