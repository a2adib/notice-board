import 'package:notice_board/core/errors/failures.dart';

/// Lightweight Dart 3 sealed result union for explicit failure handling across
/// repository and use-case boundaries without external FP dependencies.
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class FailureResult<T> extends Result<T> {
  const FailureResult(this.failure);

  final Failure failure;
}
