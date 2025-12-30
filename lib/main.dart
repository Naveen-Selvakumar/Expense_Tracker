import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'state/expense_provider.dart';
import 'state/theme_provider.dart';
import 'ui/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final expenseProvider = ExpenseProvider();
  await expenseProvider.init(); // ⬅️ IMPORTANT FIX

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => expenseProvider),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const ExpenseApp(),
    ),
  );
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: "Expense Tracker",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: theme.themeMode,
      home: const HomePage(),
    );
  }
}
