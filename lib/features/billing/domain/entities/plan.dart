import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan.freezed.dart';

/// Mirrors `planResponse` (`api/internal/billing/http/handlers.go`).
/// A null limit means unlimited, same as the backend's own `Plan`
/// struct.
@freezed
abstract class Plan with _$Plan {
  const factory Plan({
    required String id,
    required String slug,
    required String name,
    required int monthlyPriceCents,
    int? annualPriceCents,
    int? projectsLimit,
    int? usersLimit,
    int? storageLimitGb,
    int? photoLimit,
  }) = _Plan;
}
