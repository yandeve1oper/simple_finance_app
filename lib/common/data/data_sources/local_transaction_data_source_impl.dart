import 'package:simple_finance_tracker/common/data/data_sources/local_transaction_data_source.dart';
import 'package:simple_finance_tracker/common/data/models/transaction_model.dart';
import 'package:simple_finance_tracker/core/services/db_service/constants.dart';
import 'package:simple_finance_tracker/core/services/db_service/db_service.dart';

final class LocalTransactionDataSourceImpl implements LocalTransactionDataSource {
  final DBService _dbService;

  const LocalTransactionDataSourceImpl({required DBService dbService})
      : _dbService = dbService;

  @override
  Future<List<TransactionModel>> getAll() async {
    return await _dbService.getAll<TransactionModel>(HiveBoxes.transactions);
  }

  @override
  Future<void> add(TransactionModel model) async {
    await _dbService.put<TransactionModel>(
      HiveBoxes.transactions,
      model.id,
      model,
    );
  }

  @override
  Future<void> update(TransactionModel model) async {
    await _dbService.put<TransactionModel>(
      HiveBoxes.transactions,
      model.id,
      model,
    );
  }

  @override
  Future<void> delete(String id) async {
    await _dbService.delete<TransactionModel>(HiveBoxes.transactions, id);
  }
}
