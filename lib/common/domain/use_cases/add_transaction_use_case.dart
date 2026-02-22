import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class AddTransactionUseCase {
  final TransactionRepository _repository;

  AddTransactionUseCase({required TransactionRepository repository})
      : _repository = repository;

  Future<Result<void>> call(TransactionEntity entity) {
    return _repository.add(entity);
  }
}
