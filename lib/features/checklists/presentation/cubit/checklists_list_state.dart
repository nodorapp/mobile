import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';

part 'checklists_list_state.freezed.dart';

@freezed
sealed class ChecklistsListState with _$ChecklistsListState {
  const factory ChecklistsListState.initial() = ChecklistsListInitial;
  const factory ChecklistsListState.loaded(List<Checklist> checklists) =
      ChecklistsListLoaded;
}
