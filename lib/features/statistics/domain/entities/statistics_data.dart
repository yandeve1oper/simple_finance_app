import 'package:equatable/equatable.dart';

import 'package:simple_finance_tracker/core/utils/enums.dart';

class StatisticsData extends Equatable {
  final Map<TransactionCategory, double> expenseByCategory;
  final Map<TransactionCategory, double> incomeByCategory;
  final double totalIncome;
  final double totalExpense;

  const StatisticsData({
    this.expenseByCategory = const {},
    this.incomeByCategory = const {},
    this.totalIncome = 0,
    this.totalExpense = 0,
  });

  double get balance => totalIncome - totalExpense;

  @override
  List<Object?> get props => [
        expenseByCategory,
        incomeByCategory,
        totalIncome,
        totalExpense,
      ];
}
