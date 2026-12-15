import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist_sync_status_state.freezed.dart';

/// Null means no failure (still pending, or already synced) — see
/// [ChecklistsRepository.watchChecklistSyncFailure].
@freezed
sealed class ChecklistSyncStatusState with _$ChecklistSyncStatusState {
  const factory ChecklistSyncStatusState.initial() = ChecklistSyncStatusInitial;
  const factory ChecklistSyncStatusState.value(String? errorMessage) =
      ChecklistSyncStatusValue;
}
