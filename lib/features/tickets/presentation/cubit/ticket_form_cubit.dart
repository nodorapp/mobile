import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

import 'ticket_form_state.dart';

@lazySingleton
class TicketFormCubit extends Cubit<TicketFormState> {
  TicketFormCubit(this._repository) : super(const TicketFormState.initial());

  final TicketsRepository _repository;

  Future<void> createTicket({
    required String organizationId,
    required String title,
  }) async {
    emit(const TicketFormState.submitting());
    final result = await _repository.createTicket(
      organizationId: organizationId,
      title: title,
    );
    result.when(
      success: (ticket) => emit(TicketFormState.success(ticket)),
      failure: (failure) => emit(TicketFormState.failure(failure)),
    );
  }

  void reset() => emit(const TicketFormState.initial());
}
