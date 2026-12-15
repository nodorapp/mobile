import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

part 'checklist_detail_state.freezed.dart';

@freezed
sealed class ChecklistDetailState with _$ChecklistDetailState {
  const factory ChecklistDetailState.initial() = ChecklistDetailInitial;
  const factory ChecklistDetailState.loaded(List<ChecklistItem> items) =
      ChecklistDetailLoaded;
}
