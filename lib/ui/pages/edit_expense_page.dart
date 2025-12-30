import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import '../../data/models/expense.dart';
import '../widgets/category_dropdown.dart';

class EditExpensePage extends StatefulWidget {
  final Expense expense;
  const EditExpensePage(this.expense, {super.key});

  @override
  State<EditExpensePage> createState() => _EditExpensePageState();
}

class _EditExpensePageState extends State<EditExpensePage> {
  late TextEditingController title;
  late TextEditingController amount;
  late String category;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.expense.title);
    amount = TextEditingController(text: widget.expense.amount.toString());
    category = widget.expense.category;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.read<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Expense")),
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
                await p.updateExpense(
                  Expense(
                    id: widget.expense.id,
                    title: title.text,
                    amount: double.parse(amount.text),
                    category: category,
                    date: widget.expense.date,
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}
