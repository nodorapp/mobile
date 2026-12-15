import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist_item.freezed.dart';

/// Mirrors a `LocalChecklistItems` row. An item never exists locally
/// with a client-only id: it's created for the first time only once the
/// checklist's own "create" push mutation succeeds and the server's
/// `MutationResult.Items` comes back — [id] is therefore always the
/// item's real server id (`lib/core/sync/sync_engine.dart`'s
/// `_reconcileChecklistItems`), unlike every other entity in this app.
/// Practically: a checklist with no items yet just hasn't synced for the
/// first time — there's nothing to fill until it does.
@freezed
abstract class ChecklistItem with _$ChecklistItem {
  const factory ChecklistItem({
    required String id,
    required String checklistId,
    required String concept,
    bool? passes,
    String? comment,
  }) = _ChecklistItem;
}
