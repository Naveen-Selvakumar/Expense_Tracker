import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import 'add_expense_page.dart';
import 'edit_expense_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker 💸")),
      body: p.expenses.isEmpty
          ? const Center(child: Text("No expenses added yet 😔"))
          : ListView.builder(
              itemCount: p.expenses.length,
              itemBuilder: (_, i) {
                final e = p.expenses[i];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.wallet),
                    title: Text("${e.title} (₹${e.amount})"),
                    subtitle: Text("${e.category} - ${e.date}"),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => EditExpensePage(e)),
                    ),
                    onLongPress: () => p.deleteExpense(e.id!),
                  ),
                );
              }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => AddExpensePage())),
      ),
    );
  }
}
