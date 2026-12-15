import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/domain/domain.dart';

import 'checkout_state.dart';

@lazySingleton
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this._repository) : super(const CheckoutState.initial());

  final BillingRepository _repository;

  Future<void> createCheckoutLink({
    required String organizationId,
    required String planId,
    required String billingCycle,
  }) async {
    emit(const CheckoutState.submitting());
    final result = await _repository.createCheckoutLink(
      organizationId: organizationId,
      planId: planId,
      billingCycle: billingCycle,
    );
    result.when(
      success: (checkoutUrl) => emit(CheckoutState.success(checkoutUrl)),
      failure: (failure) => emit(CheckoutState.failure(failure)),
    );
  }

  void reset() => emit(const CheckoutState.initial());
}
