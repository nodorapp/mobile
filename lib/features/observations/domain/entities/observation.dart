import 'package:freezed_annotation/freezed_annotation.dart';

part 'observation.freezed.dart';

/// Mirrors the `observations.kind` CHECK constraint
/// (`api/internal/observations/domain.go`).
abstract final class ObservationKinds {
  static const photoReport = 'photo_report';
  static const fieldNote = 'field_note';
}

/// Mirrors a `LocalObservations` row (the offline-first source of truth,
/// same as `Project` — mobile Phase 5 reads these locally, never via a
/// live `GET`). [classification] is a 1–5 severity rating
/// (`observations.classification` CHECK, no further meaning defined by
/// any ADR). [status] is always `"open"` in practice: the backend's own
/// `PATCH /observations/{id}` hardcodes it on every update (`api/internal/
/// observations/http/handlers.go`), so there is currently no way to
/// close one through this API at all — not a mobile-side limitation.
@freezed
abstract class Observation with _$Observation {
  const factory Observation({
    required String id,
    required String projectId,
    required String kind,
    required String status,
    required bool isHidden,
    required DateTime createdAt,
    String? serverId,
    int? sequenceNumber,
    String? comment,
    int? classification,
    double? latitude,
    double? longitude,
  }) = _Observation;
}
