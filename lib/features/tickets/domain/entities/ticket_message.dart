import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket_message.freezed.dart';

/// Mirrors `messageResponse`. Either the requesting organization's own
/// member, or a platform admin (Nodora support) authored it —
/// [authorId] alone can't tell which from this app; that distinction
/// isn't exposed by this endpoint.
@freezed
abstract class TicketMessage with _$TicketMessage {
  const factory TicketMessage({
    required String id,
    required String ticketId,
    required String authorId,
    required String message,
  }) = _TicketMessage;
}
