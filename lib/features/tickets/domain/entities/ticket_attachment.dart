import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket_attachment.freezed.dart';

/// Mirrors `attachmentResponse` — unlike observations' media list, this
/// one never carries `mime_type`/`size_bytes` (the backend's own
/// `toAttachmentResponse` only ever sets `id`/`status`/`upload_url`),
/// so this entity doesn't either.
@freezed
abstract class TicketAttachment with _$TicketAttachment {
  const factory TicketAttachment({
    required String id,
    required String status,
    String? downloadUrl,
  }) = _TicketAttachment;
}
