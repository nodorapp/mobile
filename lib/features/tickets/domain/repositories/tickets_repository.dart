import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/entities/entities.dart';

/// Entirely REST-only (see [Ticket]'s doc) — every method here needs a
/// live connection, unlike every other Fase 5 repository.
abstract class TicketsRepository {
  Future<Result<List<Ticket>, AppFailure>> listTickets(String organizationId);

  Future<Result<Ticket, AppFailure>> createTicket({
    required String organizationId,
    required String title,
  });

  Future<Result<Empty, AppFailure>> closeTicket(String ticketId);

  Future<Result<List<TicketMessage>, AppFailure>> listMessages(
    String ticketId,
  );

  Future<Result<TicketMessage, AppFailure>> createMessage({
    required String ticketId,
    required String message,
  });

  Future<Result<List<TicketAttachment>, AppFailure>> listMessageMedia(
    String messageId,
  );

  Future<Result<Empty, AppFailure>> attachMedia({
    required String messageId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  });
}
