import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';

part 'minute_detail_state.freezed.dart';

@freezed
sealed class MinuteDetailState with _$MinuteDetailState {
  const factory MinuteDetailState.initial() = MinuteDetailInitial;
  const factory MinuteDetailState.loaded({
    required List<MinutePoint> points,
    required List<MinuteParticipant> participants,
  }) = MinuteDetailLoaded;
}
