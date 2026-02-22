import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/presentation/widgets/scaffold_with_nav_bar.dart';
import 'package:simple_finance_tracker/core/dependencies.dart';
import 'package:simple_finance_tracker/core/router/pages.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/cubits/statistics_cubit/statistics_cubit.dart';
import 'package:simple_finance_tracker/features/statistics/presentation/pages/statistics_page.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/pages/add_edit_transaction_page.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/pages/transactions_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppPages.transactions,
  errorBuilder: (_, _) => const Scaffold(
    body: Center(child: Text('Page not found')),
  ),
  routes: [
    ShellRoute(
      builder: (context, state, child) => ScaffoldWithNavBar(child: child),
      routes: [
        GoRoute(
          path: AppPages.transactions,
          pageBuilder: (context, state) => NoTransitionPage(
            child: BlocProvider(
              create: (_) => TransactionsCubit(
                loadTransactionsUseCase: injector(),
                watchTransactionsUseCase: injector(),
                addTransactionUseCase: injector(),
                updateTransactionUseCase: injector(),
                deleteTransactionUseCase: injector(),
              ),
              child: const TransactionsPage(),
            ),
          ),
        ),
        GoRoute(
          path: AppPages.statistics,
          pageBuilder: (context, state) => NoTransitionPage(
            child: BlocProvider(
              create: (_) => StatisticsCubit(
                watchStatisticsUseCase: injector(),
              ),
              child: const StatisticsPage(),
            ),
          ),
        ),
      ],
    ),
    GoRoute(
      path: AppPages.addTransaction,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => BlocProvider(
        create: (_) => TransactionFormCubit(
          addTransactionUseCase: injector(),
          updateTransactionUseCase: injector(),
        ),
        child: const AddEditTransactionPage(),
      ),
    ),
    GoRoute(
      path: AppPages.editTransaction,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final transaction = state.extra! as TransactionEntity;
        return BlocProvider(
          create: (_) => TransactionFormCubit(
            addTransactionUseCase: injector(),
            updateTransactionUseCase: injector(),
          ),
          child: AddEditTransactionPage(transaction: transaction),
        );
      },
    ),
  ],
);
