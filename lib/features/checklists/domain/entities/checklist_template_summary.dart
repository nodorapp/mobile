import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist_template_summary.freezed.dart';

/// An entry from `GET /organizations/{id}/checklist-templates` — the
/// pool a project's checklists can be instantiated from: the
/// organization's own current templates plus every master (platform-
/// owned) one. The list endpoint doesn't return items (only
/// `GET /checklist-templates/{id}` does), and the backend's
/// `templateResponse` doesn't surface `is_premium`/pricing at all yet —
/// a master template's purchase requirement only ever surfaces as a 402
/// from `POST /projects/{id}/checklists` once actually attempted, not
/// something this picker can show ahead of time.
@freezed
abstract class ChecklistTemplateSummary with _$ChecklistTemplateSummary {
  const factory ChecklistTemplateSummary({
    required String id,
    required String name,
    required bool isMaster,
    String? norm,
  }) = _ChecklistTemplateSummary;
}
