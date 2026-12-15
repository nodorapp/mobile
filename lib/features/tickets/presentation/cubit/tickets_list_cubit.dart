import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

import 'tickets_list_state.dart';

@lazySingleton
class TicketsListCubit extends Cubit<TicketsListState> {
  TicketsListCubit(this._repository) : super(const TicketsListState.initial());

  final TicketsRepository _repository;

  Future<void> load(String organizationId) async {
    emit(const TicketsListState.loading());
    final result = await _repository.listTickets(organizationId);
    result.when(
      success: (tickets) => emit(TicketsListState.loaded(tickets)),
      failure: (failure) => emit(TicketsListState.failure(failure)),
    );
  }
}
