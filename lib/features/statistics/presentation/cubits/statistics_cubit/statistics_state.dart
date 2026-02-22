import 'package:equatable/equatable.dart';

import 'package:simple_finance_tracker/core/utils/enums.dart';

enum StatisticsStatus { initial, loading, loaded, error }

class StatisticsState extends Equatable {
  final Map<TransactionCategory, double> expenseByCategory;
  final Map<TransactionCategory, double> incomeByCategory;
  final double totalIncome;
  final double totalExpense;
  final StatisticsStatus status;

  const StatisticsState({
    this.expenseByCategory = const {},
    this.incomeByCategory = const {},
    this.totalIncome = 0,
    this.totalExpense = 0,
    this.status = StatisticsStatus.initial,
  });

  StatisticsState copyWith({
    Map<TransactionCategory, double>? expenseByCategory,
    Map<TransactionCategory, double>? incomeByCategory,
    double? totalIncome,
    double? totalExpense,
    StatisticsStatus? status,
  }) =>
      StatisticsState(
        expenseByCategory: expenseByCategory ?? this.expenseByCategory,
        incomeByCategory: incomeByCategory ?? this.incomeByCategory,
        totalIncome: totalIncome ?? this.totalIncome,
        totalExpense: totalExpense ?? this.totalExpense,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [
        expenseByCategory,
        incomeByCategory,
        totalIncome,
        totalExpense,
        status,
      ];
}
