import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/add_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/delete_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/load_transactions_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/update_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/watch_transactions_use_case.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_state.dart';

class _MockLoadTransactionsUseCase extends Mock
    implements LoadTransactionsUseCase {}

class _MockWatchTransactionsUseCase extends Mock
    implements WatchTransactionsUseCase {}

class _MockAddTransactionUseCase extends Mock
    implements AddTransactionUseCase {}

class _MockUpdateTransactionUseCase extends Mock
    implements UpdateTransactionUseCase {}

class _MockDeleteTransactionUseCase extends Mock
    implements DeleteTransactionUseCase {}

final _expense = TransactionEntity(
  id: '1',
  amount: 50,
  type: TransactionType.expense,
  category: TransactionCategory.food,
  date: DateTime(2025, 1, 15),
);

final _income = TransactionEntity(
  id: '2',
  amount: 200,
  type: TransactionType.income,
  category: TransactionCategory.salary,
  date: DateTime(2025, 2, 1),
);

void main() {
  late _MockLoadTransactionsUseCase loadTransactions;
  late _MockWatchTransactionsUseCase watchTransactions;
  late _MockAddTransactionUseCase addTransaction;
  late _MockUpdateTransactionUseCase updateTransaction;
  late _MockDeleteTransactionUseCase deleteTransaction;
  late StreamController<List<TransactionEntity>> streamController;

  setUp(() {
    loadTransactions = _MockLoadTransactionsUseCase();
    watchTransactions = _MockWatchTransactionsUseCase();
    addTransaction = _MockAddTransactionUseCase();
    updateTransaction = _MockUpdateTransactionUseCase();
    deleteTransaction = _MockDeleteTransactionUseCase();
    streamController = StreamController<List<TransactionEntity>>.broadcast();

    when(() => watchTransactions()).thenAnswer((_) => streamController.stream);
    when(() => loadTransactions())
        .thenAnswer((_) async => const Result(data: []));
  });

  tearDown(() => streamController.close());

  setUpAll(() {
    registerFallbackValue(_expense);
  });

  TransactionsCubit buildCubit() => TransactionsCubit(
        loadTransactionsUseCase: loadTransactions,
        watchTransactionsUseCase: watchTransactions,
        addTransactionUseCase: addTransaction,
        updateTransactionUseCase: updateTransaction,
        deleteTransactionUseCase: deleteTransaction,
      );

  group('TransactionsCubit', () {
    test('calls loadTransactions and watchTransactions on init', () {
      final cubit = buildCubit();

      verify(() => loadTransactions()).called(1);
      verify(() => watchTransactions()).called(1);
      cubit.close();
    });

    test('emits loaded when stream emits data', () async {
      final cubit = buildCubit();

      final future = expectLater(
        cubit.stream,
        emitsThrough(
          isA<TransactionsState>()
              .having((s) => s.status, 'status', TransactionsStatus.loaded)
              .having((s) => s.transactions, 'transactions', [_expense, _income]),
        ),
      );

      streamController.add([_expense, _income]);
      await future;
      await cubit.close();
    });

    test('emits error when loadTransactions fails', () async {
      when(() => loadTransactions()).thenAnswer(
        (_) async => const Result(errorMessage: 'load failed'),
      );

      final cubit = buildCubit();

      await Future.delayed(Duration.zero);

      expect(cubit.state.status, TransactionsStatus.error);
      expect(cubit.state.errorMessage, 'load failed');
      await cubit.close();
    });

    test('addTransaction calls use case', () async {
      when(() => addTransaction(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();
      await cubit.addTransaction(_expense);

      verify(() => addTransaction(_expense)).called(1);
      await cubit.close();
    });

    test('deleteTransaction calls use case', () async {
      when(() => deleteTransaction(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();
      await cubit.deleteTransaction('1');

      verify(() => deleteTransaction('1')).called(1);
      await cubit.close();
    });

    test('updateTransaction calls use case', () async {
      when(() => updateTransaction(any()))
          .thenAnswer((_) async => const Result());

      final cubit = buildCubit();
      await cubit.updateTransaction(_expense);

      verify(() => updateTransaction(_expense)).called(1);
      await cubit.close();
    });

    group('filters', () {
      test('setTypeFilter filters by expense', () {
        final cubit = buildCubit();
        cubit.emit(TransactionsState(
          transactions: [_expense, _income],
          status: TransactionsStatus.loaded,
        ));

        cubit.setTypeFilter(TransactionType.expense);

        expect(cubit.state.typeFilter, TransactionType.expense);
        expect(cubit.state.filteredTransactions, [_expense]);
        cubit.close();
      });

      test('setTypeFilter with null shows all', () {
        final cubit = buildCubit();
        cubit.emit(TransactionsState(
          transactions: [_expense, _income],
          status: TransactionsStatus.loaded,
          typeFilter: TransactionType.expense,
        ));

        cubit.setTypeFilter(null);

        expect(cubit.state.typeFilter, isNull);
        expect(cubit.state.filteredTransactions, [_expense, _income]);
        cubit.close();
      });

      test('setDateRange filters by date', () {
        final cubit = buildCubit();
        cubit.emit(TransactionsState(
          transactions: [_expense, _income],
          status: TransactionsStatus.loaded,
        ));

        cubit.setDateRange(DateTime(2025, 1, 1), DateTime(2025, 1, 31));

        expect(cubit.state.filteredTransactions, [_expense]);
        cubit.close();
      });
    });

    group('computed getters', () {
      test('balance = totalIncome - totalExpense', () {
        final state = TransactionsState(
          transactions: [_expense, _income],
          status: TransactionsStatus.loaded,
        );

        expect(state.totalIncome, 200);
        expect(state.totalExpense, 50);
        expect(state.balance, 150);
      });

      test('empty transactions have zero balance', () {
        const state = TransactionsState();

        expect(state.totalIncome, 0);
        expect(state.totalExpense, 0);
        expect(state.balance, 0);
      });
    });
  });
}
