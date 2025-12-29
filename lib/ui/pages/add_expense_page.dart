import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import '../../data/models/expense.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  AddExpensePage({super.key});

  final titleCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: "Title"), controller: titleCtrl),
            TextField(decoration: const InputDecoration(labelText: "Amount"), controller: amountCtrl, keyboardType: TextInputType.number),
            TextField(decoration: const InputDecoration(labelText: "Category"), controller: categoryCtrl),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                provider.addExpense(
                  Expense(
                    title: titleCtrl.text,
                    amount: double.parse(amountCtrl.text),
                    category: categoryCtrl.text,
                    date: DateFormat('dd/MM/yyyy').format(DateTime.now()),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
