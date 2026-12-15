import 'package:freezed_annotation/freezed_annotation.dart';

part 'minute.freezed.dart';

/// Mirrors a `LocalMinutes` row. Creating one — topic, points, and
/// participants together — is offline-first (ADR-0031). Everything
/// past that (signing, finishing, starting a correction version) is
/// REST-only: ADR-0031 itself calls this out, since a participant must
/// be physically present to sign, which is never an offline action by
/// definition.
@freezed
abstract class Minute with _$Minute {
  const factory Minute({
    required String id,
    required String projectId,
    required String topic,
    required int version,
    required bool isCurrent,
    required bool isFinished,
    required DateTime createdAt,
    String? serverId,
  }) = _Minute;
}
