import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import '../../state/theme_provider.dart';
import 'add_expense_page.dart';
import 'edit_expense_page.dart';
import 'stats_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String filter = "All";

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ExpenseProvider>();
    final theme = Provider.of<ThemeProvider>(context);

    final expenses = filter == "All"
        ? p.expenses
        : p.expenses.where((e) => e.category == filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker 💸"),
        actions: [
          // 🌓 Theme Switch
          Switch(
            value: theme.isDarkMode,
            onChanged: (v) => theme.toggleTheme(v),
          ),

          // 📁 Category Filter
          DropdownButton(
            value: filter,
            underline: const SizedBox(),
            items: ["All", ...p.categories]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => filter = v!),
          ),

          // 📊 Stats / Charts
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const StatsPage())),
          )
        ],
      ),

      body: expenses.isEmpty
          ? const Center(child: Text("No expenses found 😔"))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (_, i) {
                final e = expenses[i];
                return Card(
                  child: ListTile(
                    title: Text("${e.title} - ₹${e.amount}"),
                    subtitle: Text("${e.category} | ${e.date}"),
                    onTap: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => EditExpensePage(e))),
                    onLongPress: () => p.deleteExpense(e.id!),
                  ),
                );
              }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const AddExpensePage())),
      ),
    );
  }
}
