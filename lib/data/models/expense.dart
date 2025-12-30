class Expense {
  int? id;
  final String title;
  final double amount;
  final String category;
  final String date;

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'category': category,
        'date': date,
      };

  factory Expense.fromMap(Map<String, dynamic> map) => Expense(
        id: map['id'],
        title: map['title'],
        amount: map['amount'] * 1.0,
        category: map['category'],
        date: map['date'],
      );
}
