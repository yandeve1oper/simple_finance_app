import 'package:simple_finance_tracker/common/domain/repositories/transaction_repository.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';

class DeleteTransactionUseCase {
  final TransactionRepository _repository;

  DeleteTransactionUseCase({required TransactionRepository repository})
      : _repository = repository;

  Future<Result<void>> call(String id) {
    return _repository.delete(id);
  }
}
