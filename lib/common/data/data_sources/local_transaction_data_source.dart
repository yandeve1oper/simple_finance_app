import 'package:simple_finance_tracker/common/data/models/transaction_model.dart';

abstract interface class LocalTransactionDataSource {
  Future<List<TransactionModel>> getAll();
  Future<void> add(TransactionModel model);
  Future<void> update(TransactionModel model);
  Future<void> delete(String id);
}
