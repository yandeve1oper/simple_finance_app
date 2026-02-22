import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/statistics/domain/entities/statistics_data.dart';

class WatchStatisticsUseCase {
  final TransactionRepository _repository;

  WatchStatisticsUseCase({required TransactionRepository repository})
      : _repository = repository;

  Stream<StatisticsData> call() {
    return _repository.transactionsStream.map((transactions) {
      final expenseByCategory = <TransactionCategory, double>{};
      final incomeByCategory = <TransactionCategory, double>{};
      double totalIncome = 0;
      double totalExpense = 0;

      for (final t in transactions) {
        if (t.type == TransactionType.expense) {
          expenseByCategory[t.category] =
              (expenseByCategory[t.category] ?? 0) + t.amount;
          totalExpense += t.amount;
        } else {
          incomeByCategory[t.category] =
              (incomeByCategory[t.category] ?? 0) + t.amount;
          totalIncome += t.amount;
        }
      }

      return StatisticsData(
        expenseByCategory: expenseByCategory,
        incomeByCategory: incomeByCategory,
        totalIncome: totalIncome,
        totalExpense: totalExpense,
      );
    });
  }
}
