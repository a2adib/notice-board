import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Domain-level failure representations that prevent raw technical exceptions
/// from ever reaching the presentation layer.
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network() = NetworkFailure;
  const factory Failure.server() = ServerFailure;
  const factory Failure.cache() = CacheFailure;
  const factory Failure.unexpected() = UnexpectedFailure;
}
