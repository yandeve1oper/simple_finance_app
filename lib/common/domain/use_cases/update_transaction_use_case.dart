import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class UpdateTransactionUseCase {
  final TransactionRepository _repository;

  UpdateTransactionUseCase({required TransactionRepository repository})
      : _repository = repository;

  Future<Result<void>> call(TransactionEntity entity) {
    return _repository.update(entity);
  }
}
