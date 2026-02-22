enum TransactionType {
  income(label: 'Income'),
  expense(label: 'Expense');

  const TransactionType({required this.label});

  final String label;
}

enum TransactionCategory {
  // Income
  salary(label: 'Salary', type: TransactionType.income),
  freelance(label: 'Freelance', type: TransactionType.income),
  investment(label: 'Investment', type: TransactionType.income),
  gift(label: 'Gift', type: TransactionType.income),
  // Expense
  food(label: 'Food', type: TransactionType.expense),
  transport(label: 'Transport', type: TransactionType.expense),
  entertainment(label: 'Entertainment', type: TransactionType.expense),
  shopping(label: 'Shopping', type: TransactionType.expense),
  bills(label: 'Bills', type: TransactionType.expense),
  health(label: 'Health', type: TransactionType.expense),
  education(label: 'Education', type: TransactionType.expense),
  // Universal
  other(label: 'Other');

  const TransactionCategory({required this.label, this.type});

  final String label;
  final TransactionType? type;

  static List<TransactionCategory> forType(TransactionType type) {
    return values.where((c) => c.type == type || c.type == null).toList();
  }
}
