import 'package:equatable/equatable.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';

enum TransactionsStatus { initial, loading, loaded, error }

class TransactionsState extends Equatable {
  final List<TransactionEntity> transactions;
  final TransactionType? typeFilter;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final TransactionsStatus status;
  final String? errorMessage;

  const TransactionsState({
    this.transactions = const [],
    this.typeFilter,
    this.dateFrom,
    this.dateTo,
    this.status = TransactionsStatus.initial,
    this.errorMessage,
  });

  List<TransactionEntity> get filteredTransactions {
    var result = transactions;

    if (typeFilter != null) {
      result = result.where((t) => t.type == typeFilter).toList();
    }

    if (dateFrom != null) {
      result = result.where((t) => !t.date.isBefore(dateFrom!)).toList();
    }

    if (dateTo != null) {
      result = result.where((t) => !t.date.isAfter(dateTo!)).toList();
    }

    return result;
  }

  double get balance => totalIncome - totalExpense;

  double get totalIncome => transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  TransactionsState copyWith({
    List<TransactionEntity>? transactions,
    TransactionType? Function()? typeFilter,
    DateTime? Function()? dateFrom,
    DateTime? Function()? dateTo,
    TransactionsStatus? status,
    String? Function()? errorMessage,
  }) =>
      TransactionsState(
        transactions: transactions ?? this.transactions,
        typeFilter: typeFilter != null ? typeFilter() : this.typeFilter,
        dateFrom: dateFrom != null ? dateFrom() : this.dateFrom,
        dateTo: dateTo != null ? dateTo() : this.dateTo,
        status: status ?? this.status,
        errorMessage:
            errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props => [
        transactions,
        typeFilter,
        dateFrom,
        dateTo,
        status,
        errorMessage,
      ];
}
