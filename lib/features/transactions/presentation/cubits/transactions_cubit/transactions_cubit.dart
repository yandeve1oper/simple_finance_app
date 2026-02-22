import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/add_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/delete_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/load_transactions_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/update_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/watch_transactions_use_case.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transactions_cubit/transactions_state.dart';

class TransactionsCubit extends Cubit<TransactionsState> {
  final LoadTransactionsUseCase _loadTransactionsUseCase;
  final WatchTransactionsUseCase _watchTransactionsUseCase;
  final AddTransactionUseCase _addTransactionUseCase;
  final UpdateTransactionUseCase _updateTransactionUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;

  StreamSubscription<List<TransactionEntity>>? _subscription;

  TransactionsCubit({
    required LoadTransactionsUseCase loadTransactionsUseCase,
    required WatchTransactionsUseCase watchTransactionsUseCase,
    required AddTransactionUseCase addTransactionUseCase,
    required UpdateTransactionUseCase updateTransactionUseCase,
    required DeleteTransactionUseCase deleteTransactionUseCase,
  })  : _loadTransactionsUseCase = loadTransactionsUseCase,
        _watchTransactionsUseCase = watchTransactionsUseCase,
        _addTransactionUseCase = addTransactionUseCase,
        _updateTransactionUseCase = updateTransactionUseCase,
        _deleteTransactionUseCase = deleteTransactionUseCase,
        super(const TransactionsState()) {
    _init();
  }

  void _init() {
    _subscription = _watchTransactionsUseCase().listen((transactions) {
      emit(state.copyWith(
        transactions: transactions,
        status: TransactionsStatus.loaded,
      ));
    });
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    emit(state.copyWith(status: TransactionsStatus.loading));
    final result = await _loadTransactionsUseCase();
    if (!result.ok) {
      emit(state.copyWith(
        status: TransactionsStatus.error,
        errorMessage: () => result.errorMessage,
      ));
    }
  }

  Future<void> addTransaction(TransactionEntity entity) async {
    final result = await _addTransactionUseCase(entity);
    if (!result.ok) {
      emit(state.copyWith(errorMessage: () => result.errorMessage));
    }
  }

  Future<void> updateTransaction(TransactionEntity entity) async {
    final result = await _updateTransactionUseCase(entity);
    if (!result.ok) {
      emit(state.copyWith(errorMessage: () => result.errorMessage));
    }
  }

  Future<void> deleteTransaction(String id) async {
    final result = await _deleteTransactionUseCase(id);
    if (!result.ok) {
      emit(state.copyWith(errorMessage: () => result.errorMessage));
    }
  }

  void setTypeFilter(TransactionType? type) {
    emit(state.copyWith(typeFilter: () => type));
  }

  void setDateRange(DateTime? from, DateTime? to) {
    emit(state.copyWith(
      dateFrom: () => from,
      dateTo: () => to,
    ));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
