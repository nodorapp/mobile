import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class AppFailure with _$AppFailure implements Exception {
  const factory AppFailure.connection() = ConnectionFailure;

  const factory AppFailure.server({
    @Default('') String message,
  }) = ServerFailure;

  const factory AppFailure.cache() = CacheFailure;

  const factory AppFailure.timeout() = TimeoutFailure;

  const factory AppFailure.unauthorized({
    @Default('') String message,
  }) = UnauthorizedFailure;

  /// The user backed out of a flow themselves (e.g. dismissed the Google
  /// account picker) — not an error, so callers should usually just go
  /// back to the previous state silently instead of showing this.
  const factory AppFailure.cancelled() = CancelledFailure;
}
