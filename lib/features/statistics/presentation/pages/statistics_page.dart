import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/core/theme/app_colors.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/cubits/statistics_cubit/statistics_cubit.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/widgets/category_pie_chart.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/widgets/summary_card.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: const _StatisticsPageView(),
    );
  }
}

class _StatisticsPageView extends StatelessWidget {
  const _StatisticsPageView();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          _SummaryCards(),
          SizedBox(height: 24),
          _ExpenseChart(),
          SizedBox(height: 24),
          _IncomeChart(),
        ],
      ),
    );
  }
}

class _SummaryCards extends StatelessWidget {
  const _SummaryCards();

  @override
  Widget build(BuildContext context) {
    final (totalIncome, totalExpense) = context.select(
      (StatisticsCubit c) => (c.state.totalIncome, c.state.totalExpense),
    );
    final balance = totalIncome - totalExpense;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Row(
      children: [
        Expanded(
          child: SummaryCard(
            label: 'Income',
            amount: totalIncome,
            color: AppColors.income,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SummaryCard(
            label: 'Expense',
            amount: totalExpense,
            color: AppColors.expense,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SummaryCard(
            label: 'Balance',
            amount: balance,
            color: primaryColor,
          ),
        ),
      ],
    );
  }
}

class _ExpenseChart extends StatelessWidget {
  const _ExpenseChart();

  @override
  Widget build(BuildContext context) {
    final data = context.select(
      (StatisticsCubit c) => c.state.expenseByCategory,
    );

    if (data.isEmpty) return const SizedBox.shrink();

    return CategoryPieChart(title: 'Expenses by Category', data: data);
  }
}

class _IncomeChart extends StatelessWidget {
  const _IncomeChart();

  @override
  Widget build(BuildContext context) {
    final data = context.select(
      (StatisticsCubit c) => c.state.incomeByCategory,
    );

    if (data.isEmpty) return const SizedBox.shrink();

    return CategoryPieChart(title: 'Income by Category', data: data);
  }
}
