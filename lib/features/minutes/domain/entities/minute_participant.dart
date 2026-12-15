import 'package:freezed_annotation/freezed_annotation.dart';

part 'minute_participant.freezed.dart';

@freezed
abstract class MinuteParticipant with _$MinuteParticipant {
  const factory MinuteParticipant({
    required String minuteId,
    required String userId,
    required String organizationId,
    required bool signed,
    String? userEmail,
    String? userName,
    DateTime? signedAt,
  }) = _MinuteParticipant;
}

/// A participant to submit when creating a minute — picked from the
/// project's member list (`ProjectsRepository.listMembers`), which is
/// why [userEmail]/[userName] travel alongside the ids the backend
/// actually wants: they're never sent over the wire, only seeded into
/// [LocalMinuteParticipants] for this device's own offline display.
@freezed
abstract class MinuteParticipantInput with _$MinuteParticipantInput {
  const factory MinuteParticipantInput({
    required String userId,
    required String organizationId,
    required String userEmail,
    required String userName,
  }) = _MinuteParticipantInput;
}
