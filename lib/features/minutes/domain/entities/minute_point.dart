import 'package:freezed_annotation/freezed_annotation.dart';

part 'minute_point.freezed.dart';

@freezed
abstract class MinutePoint with _$MinutePoint {
  const factory MinutePoint({
    required String id,
    required String minuteId,
    required int position,
    required String point,
    String? conclusion,
  }) = _MinutePoint;
}

/// A point to submit when creating a minute — no id/position yet,
/// those are assigned once [MinutesRepository.createMinute] seeds the
/// local rows.
@freezed
abstract class MinutePointInput with _$MinutePointInput {
  const factory MinutePointInput({
    required String point,
    String? conclusion,
  }) = _MinutePointInput;
}
