import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

part 'minute_participant_picker_state.freezed.dart';

@freezed
sealed class MinuteParticipantPickerState with _$MinuteParticipantPickerState {
  const factory MinuteParticipantPickerState.initial() =
      MinuteParticipantPickerInitial;
  const factory MinuteParticipantPickerState.loading() =
      MinuteParticipantPickerLoading;
  const factory MinuteParticipantPickerState.loaded(
    List<ProjectMember> members,
  ) = MinuteParticipantPickerLoaded;
  const factory MinuteParticipantPickerState.failure(AppFailure failure) =
      MinuteParticipantPickerFailureState;
}
