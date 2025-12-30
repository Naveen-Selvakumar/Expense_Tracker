import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/expense_provider.dart';
import '../widgets/chart_pie.dart';
import '../widgets/chart_bar.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ExpenseProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Statistics 📊")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Total This Month: ₹${p.monthlyTotal.toStringAsFixed(2)}",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 20),

            Expanded(child: PieChartWidget(data: p.totalByCategory)),
            const SizedBox(height: 20),

            Expanded(child: BarChartWidget(data: p.totalByCategory)),
          ],
        ),
      ),
    );
  }
}
