import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

import 'ticket_detail_state.dart';

/// Owns a ticket's whole thread: its messages and, per message, the
/// attachments on it — there's no single endpoint for "every attachment
/// on this ticket", only per-message (`listMessageMedia`), so [load]
/// fans out one call per message after the message list comes back.
@lazySingleton
class TicketDetailCubit extends Cubit<TicketDetailState> {
  TicketDetailCubit(this._repository)
      : super(const TicketDetailState.initial());

  final TicketsRepository _repository;

  Future<void> load(String ticketId) async {
    emit(const TicketDetailState.loading());
    final result = await _repository.listMessages(ticketId);
    await result.when(
      success: (messages) async {
        final attachmentsByMessageId = <String, List<TicketAttachment>>{};
        for (final message in messages) {
          final attachments = await _repository.listMessageMedia(message.id);
          attachmentsByMessageId[message.id] =
              attachments.whenOrNull(success: (attachments) => attachments) ??
                  const [];
        }
        emit(
          TicketDetailState.loaded(
            messages: messages,
            attachmentsByMessageId: attachmentsByMessageId,
          ),
        );
      },
      failure: (failure) async => emit(TicketDetailState.failure(failure)),
    );
  }

  Future<AppFailure?> sendMessage({
    required String ticketId,
    required String message,
  }) async {
    final result = await _repository.createMessage(
      ticketId: ticketId,
      message: message,
    );
    final failure = result.whenOrNull(failure: (failure) => failure);
    if (failure == null) {
      await load(ticketId);
    }
    return failure;
  }

  Future<AppFailure?> attachMedia({
    required String messageId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    final result = await _repository.attachMedia(
      messageId: messageId,
      localFilePath: localFilePath,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
    final failure = result.whenOrNull(failure: (failure) => failure);
    if (failure != null) return failure;

    final current = state;
    if (current is! TicketDetailLoaded) return null;
    final attachments = await _repository.listMessageMedia(messageId);
    attachments.when(
      success: (attachments) => emit(
        TicketDetailState.loaded(
          messages: current.messages,
          attachmentsByMessageId: {
            ...current.attachmentsByMessageId,
            messageId: attachments,
          },
        ),
      ),
      failure: (_) {},
    );
    return null;
  }

  Future<AppFailure?> closeTicket(String ticketId) async {
    final result = await _repository.closeTicket(ticketId);
    return result.whenOrNull(failure: (failure) => failure);
  }
}
