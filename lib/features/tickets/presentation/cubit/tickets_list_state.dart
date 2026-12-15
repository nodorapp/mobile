import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';

part 'tickets_list_state.freezed.dart';

@freezed
sealed class TicketsListState with _$TicketsListState {
  const factory TicketsListState.initial() = TicketsListInitial;
  const factory TicketsListState.loading() = TicketsListLoading;
  const factory TicketsListState.loaded(List<Ticket> tickets) =
      TicketsListLoaded;
  const factory TicketsListState.failure(AppFailure failure) =
      TicketsListFailureState;
}
