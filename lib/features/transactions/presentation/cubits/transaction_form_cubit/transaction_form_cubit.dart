import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/add_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/update_transaction_use_case.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_state.dart';

class TransactionFormCubit extends Cubit<TransactionFormState> {
  final AddTransactionUseCase _addTransactionUseCase;
  final UpdateTransactionUseCase _updateTransactionUseCase;

  TransactionFormCubit({
    required AddTransactionUseCase addTransactionUseCase,
    required UpdateTransactionUseCase updateTransactionUseCase,
  })  : _addTransactionUseCase = addTransactionUseCase,
        _updateTransactionUseCase = updateTransactionUseCase,
        super(const TransactionFormState());

  Future<void> addTransaction(TransactionEntity entity) async {
    emit(state.copyWith(status: TransactionFormStatus.submitting));
    final result = await _addTransactionUseCase(entity);
    if (result.ok) {
      emit(state.copyWith(status: TransactionFormStatus.success));
    } else {
      emit(state.copyWith(
        status: TransactionFormStatus.error,
        errorMessage: () => result.errorMessage,
      ));
    }
  }

  Future<void> updateTransaction(TransactionEntity entity) async {
    emit(state.copyWith(status: TransactionFormStatus.submitting));
    final result = await _updateTransactionUseCase(entity);
    if (result.ok) {
      emit(state.copyWith(status: TransactionFormStatus.success));
    } else {
      emit(state.copyWith(
        status: TransactionFormStatus.error,
        errorMessage: () => result.errorMessage,
      ));
    }
  }
}
