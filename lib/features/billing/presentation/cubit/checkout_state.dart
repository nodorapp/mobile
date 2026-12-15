import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/core/core.dart';

part 'checkout_state.freezed.dart';

@freezed
sealed class CheckoutState with _$CheckoutState {
  const factory CheckoutState.initial() = CheckoutInitial;
  const factory CheckoutState.submitting() = CheckoutSubmitting;
  const factory CheckoutState.success(String checkoutUrl) = CheckoutSuccess;
  const factory CheckoutState.failure(AppFailure failure) =
      CheckoutFailureState;
}
