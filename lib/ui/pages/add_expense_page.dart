import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import '../../data/models/expense.dart';
import '../widgets/category_dropdown.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final title = TextEditingController();
  final amount = TextEditingController();
  String category = categories.first;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: title, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: amount, decoration: const InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),
            CategoryDropdown(value: category, onChange: (v) => setState(() => category = v)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await provider.addExpense(
                  Expense(
                    title: title.text,
                    amount: double.parse(amount.text),
                    category: category,
                    date: DateFormat("dd/MM/yyyy").format(DateTime.now()),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
