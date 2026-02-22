import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';

class WatchTransactionsUseCase {
  final TransactionRepository _repository;

  WatchTransactionsUseCase({required TransactionRepository repository})
      : _repository = repository;

  Stream<List<TransactionEntity>> call() {
    return _repository.transactionsStream;
  }
}
