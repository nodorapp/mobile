import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';

part 'minutes_list_state.freezed.dart';

@freezed
sealed class MinutesListState with _$MinutesListState {
  const factory MinutesListState.initial() = MinutesListInitial;
  const factory MinutesListState.loaded(List<Minute> minutes) =
      MinutesListLoaded;
}
