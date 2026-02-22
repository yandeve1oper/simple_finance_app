import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class LoadTransactionsUseCase {
  final TransactionRepository _repository;

  LoadTransactionsUseCase({required TransactionRepository repository})
      : _repository = repository;

  Future<Result<List<TransactionEntity>>> call() {
    return _repository.getAll();
  }
}
