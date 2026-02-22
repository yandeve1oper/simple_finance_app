import 'dart:async';

import 'package:simple_finance_tracker/common/data/data_sources/local_transaction_data_source.dart';
import 'package:simple_finance_tracker/common/data/models/transaction_model.dart';
import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

final class TransactionRepositoryImpl implements TransactionRepository {
  final LocalTransactionDataSource _localDataSource;

  final StreamController<List<TransactionEntity>> _controller =
      StreamController<List<TransactionEntity>>.broadcast();

  List<TransactionEntity>? _cache;

  TransactionRepositoryImpl({
    required LocalTransactionDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  List<TransactionEntity> get transactions => _cache ?? [];

  @override
  Stream<List<TransactionEntity>> get transactionsStream async* {
    if (_cache != null) {
      yield _cache!;
    }
    yield* _controller.stream;
  }

  void _updateCache(List<TransactionEntity> updated) {
    updated.sort((a, b) => b.date.compareTo(a.date));
    _cache = updated;
    _controller.add(updated);
  }

  @override
  Future<Result<List<TransactionEntity>>> getAll() async {
    try {
      final models = await _localDataSource.getAll();
      final entities = models.map((m) => m.toEntity()).toList();
      _updateCache(entities);
      return Result(data: entities);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> add(TransactionEntity entity) async {
    try {
      final model = TransactionModel.fromEntity(entity);
      await _localDataSource.add(model);
      _updateCache([...transactions, entity]);
      return const Result(data: null);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> update(TransactionEntity entity) async {
    try {
      final model = TransactionModel.fromEntity(entity);
      await _localDataSource.update(model);
      _updateCache(
        transactions
            .map((t) => t.id == entity.id ? entity : t)
            .toList(),
      );
      return const Result(data: null);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _localDataSource.delete(id);
      _updateCache(
        transactions.where((t) => t.id != id).toList(),
      );
      return const Result(data: null);
    } catch (e) {
      return Result(errorMessage: e.toString());
    }
  }
}
