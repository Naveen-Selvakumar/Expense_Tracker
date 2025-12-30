import 'package:flutter/material.dart';

const categories = [
  "Food 🍔",
  "Transport 🚕",
  "Shopping 🛍️",
  "Subscription 📺",
  "Bills 💡",
  "Other 📝",
];

class CategoryDropdown extends StatelessWidget {
  final String value;
  final Function(String) onChange;

  const CategoryDropdown({super.key, required this.value, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: value,
      items: categories.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (v) => onChange(v!),
      decoration: const InputDecoration(labelText: "Category"),
    );
  }
}
