import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket.freezed.dart';

/// Mirrors `ticketResponse` (`api/internal/tickets/http/handlers.go`).
/// Tickets have no entry in `api/internal/sync/domain.go`'s
/// `EntityType*` constants — this whole module is REST-only, unlike
/// every Fase 5 feature, so there's no local Drift table and no
/// offline support: a ticket can only be opened, read, or responded to
/// while connected. That's the ADR-0031 scope boundary itself, not a
/// mobile-side cut corner — support tickets predate any sync ADR
/// (`tickets.Service`'s own doc comment).
@freezed
abstract class Ticket with _$Ticket {
  const factory Ticket({
    required String id,
    required String organizationId,
    required String title,
    required bool isClosed,
  }) = _Ticket;
}
