import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist.freezed.dart';

/// Mirrors a `LocalChecklists` row — the offline-first source of truth,
/// same reasoning as `Project`/`Observation`. Creating one is offline-
/// first (ADR-0031), but unlike those two, filling an item
/// (`ChecklistItem`) and finishing are *also* offline-first — the sync
/// protocol has dedicated `checklist_item_fill`/`checklist_finish`
/// mutation types for exactly that (`api/internal/sync/domain.go`), so
/// this module never needs a REST-only code path at all.
@freezed
abstract class Checklist with _$Checklist {
  const factory Checklist({
    required String id,
    required String projectId,
    required String checklistTemplateId,
    required int version,
    required bool isCurrent,
    required bool isFinished,
    required DateTime createdAt,
    String? serverId,
    String? location,
  }) = _Checklist;
}
