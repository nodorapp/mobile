import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/domain/domain.dart';

part 'billing_state.freezed.dart';

@freezed
sealed class BillingState with _$BillingState {
  const factory BillingState.initial() = BillingInitial;
  const factory BillingState.loading() = BillingLoading;
  const factory BillingState.loaded({
    required Subscription subscription,
    Plan? currentPlan,
    required List<Plan> plans,
    required bool isOwner,
  }) = BillingLoaded;
  const factory BillingState.failure(AppFailure failure) = BillingFailureState;
}
