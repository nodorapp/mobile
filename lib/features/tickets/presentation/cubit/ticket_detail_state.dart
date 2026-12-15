import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

part 'ticket_detail_state.freezed.dart';

@freezed
sealed class TicketDetailState with _$TicketDetailState {
  const factory TicketDetailState.initial() = TicketDetailInitial;
  const factory TicketDetailState.loading() = TicketDetailLoading;
  const factory TicketDetailState.loaded({
    required List<TicketMessage> messages,
    required Map<String, List<TicketAttachment>> attachmentsByMessageId,
  }) = TicketDetailLoaded;
  const factory TicketDetailState.failure(AppFailure failure) =
      TicketDetailFailureState;
}
