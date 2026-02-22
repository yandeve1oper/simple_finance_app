import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel extends HiveObject with _$TransactionModel {
  TransactionModel._();

  factory TransactionModel({
    required final String id,
    required final double amount,
    required final String type,
    required final String category,
    required final DateTime date,
    final String? notes,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  factory TransactionModel.fromEntity(TransactionEntity entity) =>
      TransactionModel(
        id: entity.id,
        amount: entity.amount,
        type: entity.type.name,
        category: entity.category.name,
        date: entity.date,
        notes: entity.notes,
      );

  TransactionEntity toEntity() => TransactionEntity(
        id: id,
        amount: amount,
        type: TransactionType.values.byName(type),
        category: TransactionCategory.values.byName(category),
        date: date,
        notes: notes,
      );
}
