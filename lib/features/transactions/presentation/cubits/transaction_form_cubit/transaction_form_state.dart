import 'package:equatable/equatable.dart';

enum TransactionFormStatus { initial, submitting, success, error }

class TransactionFormState extends Equatable {
  final TransactionFormStatus status;
  final String? errorMessage;

  const TransactionFormState({
    this.status = TransactionFormStatus.initial,
    this.errorMessage,
  });

  TransactionFormState copyWith({
    TransactionFormStatus? status,
    String? Function()? errorMessage,
  }) =>
      TransactionFormState(
        status: status ?? this.status,
        errorMessage:
            errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props => [status, errorMessage];
}
