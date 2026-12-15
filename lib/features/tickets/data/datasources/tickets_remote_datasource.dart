import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// Every call the tickets module needs (`api/internal/tickets/http/
/// handlers.go`) — the whole module is REST-only (no sync entity type),
/// so unlike every other Fase 5 feature this is the *only* datasource,
/// with no offline-first counterpart.
@lazySingleton
class TicketsRemoteDatasource with RequestMixin {
  Future<List<dynamic>> listTickets(String organizationId) {
    return get<List<dynamic>>(path: '/organizations/$organizationId/tickets');
  }

  Future<Map<String, dynamic>> createTicket({
    required String organizationId,
    required String title,
  }) {
    return post<Map<String, dynamic>>(
      path: '/organizations/$organizationId/tickets',
      body: {'title': title},
    );
  }

  Future<void> closeTicket(String ticketId) {
    return post<void>(path: '/tickets/$ticketId/close');
  }

  Future<List<dynamic>> listMessages(String ticketId) {
    return get<List<dynamic>>(path: '/tickets/$ticketId/messages');
  }

  Future<Map<String, dynamic>> createMessage({
    required String ticketId,
    required String message,
  }) {
    return post<Map<String, dynamic>>(
      path: '/tickets/$ticketId/messages',
      body: {'message': message},
    );
  }

  Future<List<dynamic>> listMessageMedia(String messageId) {
    return get<List<dynamic>>(path: '/ticket-messages/$messageId/media');
  }

  Future<Map<String, dynamic>> requestMessageMedia({
    required String messageId,
    required String mimeType,
    required int sizeBytes,
  }) {
    return post<Map<String, dynamic>>(
      path: '/ticket-messages/$messageId/media',
      body: {
        'mime_type': mimeType,
        'size_bytes': sizeBytes,
        'uploaded_from': 'mobile',
      },
    );
  }

  Future<void> confirmMessageMedia({
    required String messageId,
    required String mediaAssetId,
  }) {
    return post<void>(
      path: '/ticket-messages/$messageId/media/$mediaAssetId/confirm',
    );
  }

  Future<String> downloadUrl(String mediaAssetId) async {
    final data = await get<Map<String, dynamic>>(
      path: '/ticket-media/$mediaAssetId/download-url',
    );
    return data['download_url'] as String;
  }
}
