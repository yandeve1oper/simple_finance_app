import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

abstract interface class TransactionRepository {
  List<TransactionEntity> get transactions;
  Stream<List<TransactionEntity>> get transactionsStream;

  Future<Result<List<TransactionEntity>>> getAll();
  Future<Result<void>> add(TransactionEntity entity);
  Future<Result<void>> update(TransactionEntity entity);
  Future<Result<void>> delete(String id);
}
