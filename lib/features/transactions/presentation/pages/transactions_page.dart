import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/presentation/widgets/theme_toggle_button.dart';
import 'package:simple_finance_tracker/core/router/pages.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_state.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/widgets/balance_card.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/widgets/filter_bar.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/widgets/transaction_list_item.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance Tracker'),
        actions: const [ThemeToggleButton()],
      ),
      body: const _TransactionsPageView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppPages.addTransaction),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TransactionsPageView extends StatelessWidget {
  const _TransactionsPageView();

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select(
      (TransactionsCubit c) => c.state.status == TransactionsStatus.loading,
    );

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return const Column(
      children: [
        _BalanceSection(),
        _FilterSection(),
        Expanded(child: _TransactionsList()),
      ],
    );
  }
}

class _BalanceSection extends StatelessWidget {
  const _BalanceSection();

  @override
  Widget build(BuildContext context) {
    final (balance, totalIncome, totalExpense) = context.select(
      (TransactionsCubit c) =>
          (c.state.balance, c.state.totalIncome, c.state.totalExpense),
    );

    return BalanceCard(
      balance: balance,
      totalIncome: totalIncome,
      totalExpense: totalExpense,
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection();

  @override
  Widget build(BuildContext context) {
    final (typeFilter, dateFrom, dateTo) = context.select(
      (TransactionsCubit c) =>
          (c.state.typeFilter, c.state.dateFrom, c.state.dateTo),
    );
    final cubit = context.read<TransactionsCubit>();

    return FilterBar(
      typeFilter: typeFilter,
      dateFrom: dateFrom,
      dateTo: dateTo,
      onTypeFilterChanged: cubit.setTypeFilter,
      onDateRangeChanged: cubit.setDateRange,
    );
  }
}

class _TransactionsList extends StatelessWidget {
  const _TransactionsList();

  void _navigateToEdit(BuildContext context, TransactionEntity transaction) {
    context.push(AppPages.editTransaction, extra: transaction);
  }

  void _deleteTransaction(BuildContext context, String id) {
    context.read<TransactionsCubit>().deleteTransaction(id);
  }

  @override
  Widget build(BuildContext context) {
    final transactions = context.select(
      (TransactionsCubit c) => c.state.filteredTransactions,
    );

    if (transactions.isEmpty) {
      return const Center(child: Text('No transactions yet'));
    }

    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return TransactionListItem(
          transaction: transaction,
          onTap: () => _navigateToEdit(context, transaction),
          onDismissed: () => _deleteTransaction(context, transaction.id),
        );
      },
    );
  }
}
