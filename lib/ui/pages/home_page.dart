import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import 'add_expense_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker 💸")),
      body: provider.expenses.isEmpty
          ? const Center(child: Text("No expenses added yet 😔"))
          : ListView.builder(
              itemCount: provider.expenses.length,
              itemBuilder: (context, i) {
                final e = provider.expenses[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Text("${e.category} | ${e.date}"),
                    trailing: Text("₹${e.amount}",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    onLongPress: () {
                      provider.deleteExpense(e.id!);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => AddExpensePage())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
