import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../data/local/db_helper.dart';
import '../data/models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> expenses = [];
  late Database db;
  
  List<String> categories = [
    "Food 🍔", "Transport 🚕", "Shopping 🛍️",
    "Bills 💡", "Subscription 📺", "Other 📝"
  ];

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

  Map<String, double> get totalByCategory {
    final map = <String, double>{};
    for (var e in expenses) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }

  double get monthlyTotal {
    final currentMonth = DateTime.now().month;
    return expenses
        .where((e) => DateTime.parse(_reverseDate(e.date)).month == currentMonth)
        .fold(0, (sum, e) => sum + e.amount);
  }

  String _reverseDate(String d) {
    final parts = d.split("/");
    return "${parts[2]}-${parts[1]}-${parts[0]}"; // yyyy-MM-dd
  }
}
