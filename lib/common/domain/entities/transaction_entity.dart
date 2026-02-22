import 'package:equatable/equatable.dart';

import 'package:simple_finance_tracker/core/utils/enums.dart';

class TransactionEntity extends Equatable {
  final String id;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? notes;

  const TransactionEntity({
    required this.id,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.notes,
  });

  TransactionEntity copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    TransactionCategory? category,
    DateTime? date,
    String? notes,
  }) =>
      TransactionEntity(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        type: type ?? this.type,
        category: category ?? this.category,
        date: date ?? this.date,
        notes: notes ?? this.notes,
      );

  @override
  List<Object?> get props => [id, amount, type, category, date, notes];
}
