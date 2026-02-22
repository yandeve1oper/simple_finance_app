import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/common/domain/result.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/add_transaction_use_case.dart';
import 'package:simple_finance_tracker/common/domain/use_cases/update_transaction_use_case.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_state.dart';

class _MockAddTransactionUseCase extends Mock
    implements AddTransactionUseCase {}

class _MockUpdateTransactionUseCase extends Mock
    implements UpdateTransactionUseCase {}

final _entity = TransactionEntity(
  id: '1',
  amount: 100,
  type: TransactionType.expense,
  category: TransactionCategory.food,
  date: DateTime(2025, 1, 1),
);

void main() {
  late _MockAddTransactionUseCase addTransaction;
  late _MockUpdateTransactionUseCase updateTransaction;

  setUp(() {
    addTransaction = _MockAddTransactionUseCase();
    updateTransaction = _MockUpdateTransactionUseCase();
  });

  setUpAll(() {
    registerFallbackValue(_entity);
  });

  TransactionFormCubit buildCubit() => TransactionFormCubit(
        addTransactionUseCase: addTransaction,
        updateTransactionUseCase: updateTransaction,
      );

  group('TransactionFormCubit', () {
    test('initial state is correct', () {
      final cubit = buildCubit();

      expect(cubit.state.status, TransactionFormStatus.initial);
      expect(cubit.state.errorMessage, isNull);
      cubit.close();
    });

    group('addTransaction', () {
      test('emits submitting then success', () async {
        when(() => addTransaction(any()))
            .thenAnswer((_) async => const Result());

        final cubit = buildCubit();

        expectLater(
          cubit.stream,
          emitsInOrder([
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.submitting),
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.success),
          ]),
        );

        await cubit.addTransaction(_entity);
        await cubit.close();
      });

      test('emits submitting then error on failure', () async {
        when(() => addTransaction(any()))
            .thenAnswer((_) async => const Result(errorMessage: 'add failed'));

        final cubit = buildCubit();

        expectLater(
          cubit.stream,
          emitsInOrder([
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.submitting),
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.error)
                .having((s) => s.errorMessage, 'errorMessage', 'add failed'),
          ]),
        );

        await cubit.addTransaction(_entity);
        await cubit.close();
      });
    });

    group('updateTransaction', () {
      test('emits submitting then success', () async {
        when(() => updateTransaction(any()))
            .thenAnswer((_) async => const Result());

        final cubit = buildCubit();

        expectLater(
          cubit.stream,
          emitsInOrder([
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.submitting),
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.success),
          ]),
        );

        await cubit.updateTransaction(_entity);
        await cubit.close();
      });

      test('emits submitting then error on failure', () async {
        when(() => updateTransaction(any()))
            .thenAnswer((_) async => const Result(errorMessage: 'update failed'));

        final cubit = buildCubit();

        expectLater(
          cubit.stream,
          emitsInOrder([
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.submitting),
            isA<TransactionFormState>()
                .having((s) => s.status, 'status', TransactionFormStatus.error)
                .having((s) => s.errorMessage, 'errorMessage', 'update failed'),
          ]),
        );

        await cubit.updateTransaction(_entity);
        await cubit.close();
      });
    });
  });
}
