import 'package:freezed_annotation/freezed_annotation.dart';

part 'organization_summary.freezed.dart';

/// One entry of `GET /organizations` (every organization the signed-in
/// user belongs to) — distinct from [UserProfile.currentOrganizationId],
/// which is just the id of whichever one of these is active.
@freezed
abstract class OrganizationSummary with _$OrganizationSummary {
  const factory OrganizationSummary({
    required String id,
    required String name,
    required String taxId,
  }) = _OrganizationSummary;
}
