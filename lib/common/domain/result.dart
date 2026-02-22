final class Result<T> {
  final T? data;
  final String? errorMessage;
  final String? errorCode;

  bool get ok => errorMessage == null && errorCode == null;

  const Result({
    this.data,
    this.errorMessage,
    this.errorCode,
  });

  Result<R> copyWith<R>({
    final R? data,
    final String? errorMessage,
    final String? errorCode,
  }) =>
      Result<R>(
        data: data ?? this.data as R?,
        errorMessage: errorMessage ?? this.errorMessage,
        errorCode: errorCode ?? this.errorCode,
      );
}
