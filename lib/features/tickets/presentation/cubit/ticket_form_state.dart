import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

part 'ticket_form_state.freezed.dart';

@freezed
sealed class TicketFormState with _$TicketFormState {
  const factory TicketFormState.initial() = TicketFormInitial;
  const factory TicketFormState.submitting() = TicketFormSubmitting;
  const factory TicketFormState.success(Ticket ticket) = TicketFormSuccess;
  const factory TicketFormState.failure(AppFailure failure) =
      TicketFormFailureState;
}
