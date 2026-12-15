import 'dart:io';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/data/datasources/tickets_remote_datasource.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TicketsRepository)
class TicketsRepositoryImpl with NetworkMixin implements TicketsRepository {
  TicketsRepositoryImpl(this._remote);

  final TicketsRemoteDatasource _remote;

  @override
  Future<Result<List<Ticket>, AppFailure>> listTickets(
    String organizationId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listTickets(organizationId);
      return data.cast<Map<String, dynamic>>().map(_toTicket).toList();
    });
  }

  @override
  Future<Result<Ticket, AppFailure>> createTicket({
    required String organizationId,
    required String title,
  }) {
    return ifHasConnection(() async {
      final data = await _remote.createTicket(
        organizationId: organizationId,
        title: title,
      );
      return _toTicket(data);
    });
  }

  @override
  Future<Result<Empty, AppFailure>> closeTicket(String ticketId) {
    return ifHasConnection(() async {
      await _remote.closeTicket(ticketId);
      return empty;
    });
  }

  @override
  Future<Result<List<TicketMessage>, AppFailure>> listMessages(
    String ticketId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listMessages(ticketId);
      return data.cast<Map<String, dynamic>>().map(_toMessage).toList();
    });
  }

  @override
  Future<Result<TicketMessage, AppFailure>> createMessage({
    required String ticketId,
    required String message,
  }) {
    return ifHasConnection(() async {
      final data = await _remote.createMessage(
        ticketId: ticketId,
        message: message,
      );
      return _toMessage(data);
    });
  }

  @override
  Future<Result<List<TicketAttachment>, AppFailure>> listMessageMedia(
    String messageId,
  ) {
    return ifHasConnection(() async {
      final data = await _remote.listMessageMedia(messageId);
      final attachments = <TicketAttachment>[];
      for (final raw in data.cast<Map<String, dynamic>>()) {
        final id = raw['id'] as String;
        final status = raw['status'] as String;
        attachments.add(
          TicketAttachment(
            id: id,
            status: status,
            downloadUrl:
                status == 'available' ? await _remote.downloadUrl(id) : null,
          ),
        );
      }
      return attachments;
    });
  }

  @override
  Future<Result<Empty, AppFailure>> attachMedia({
    required String messageId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) {
    return ifHasConnection(() async {
      final requested = await _remote.requestMessageMedia(
        messageId: messageId,
        mimeType: mimeType,
        sizeBytes: sizeBytes,
      );
      final uploadUrl = requested['upload_url'] as String;
      final mediaAssetId = requested['id'] as String;

      final bytes = await File(localFilePath).readAsBytes();
      // A bare Dio with none of getIt<Dio>()'s interceptors — same
      // reasoning as observations'/documents' own upload calls:
      // uploadUrl is an absolute URL to object storage, signed over
      // exactly this Content-Type.
      final upload = Dio();
      final response = await upload.put<void>(
        uploadUrl,
        data: bytes,
        options: Options(headers: {'Content-Type': mimeType}),
      );
      if ((response.statusCode ?? 0) ~/ 100 != 2) {
        throw const ServerException(message: 'Upload to storage failed');
      }

      await _remote.confirmMessageMedia(
        messageId: messageId,
        mediaAssetId: mediaAssetId,
      );
      return empty;
    });
  }

  Ticket _toTicket(Map<String, dynamic> raw) {
    return Ticket(
      id: raw['id'] as String,
      organizationId: raw['organization_id'] as String,
      title: raw['title'] as String,
      isClosed: raw['is_closed'] as bool,
    );
  }

  TicketMessage _toMessage(Map<String, dynamic> raw) {
    return TicketMessage(
      id: raw['id'] as String,
      ticketId: raw['ticket_id'] as String,
      authorId: raw['author_id'] as String,
      message: raw['message'] as String,
    );
  }
}
