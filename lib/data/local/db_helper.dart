import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/expense.dart';

class DBHelper {
  static const String _expensesKey = 'expenses';

  static Future<List<Expense>> getExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final String? expensesJson = prefs.getString(_expensesKey);
    
    if (expensesJson == null) {
      return [];
    }
    
    final List<dynamic> decoded = json.decode(expensesJson);
    return decoded.map((e) => Expense.fromMap(e)).toList();
  }

  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(
      expenses.map((e) => e.toMap()).toList(),
    );
    await prefs.setString(_expensesKey, encoded);
  }
}
