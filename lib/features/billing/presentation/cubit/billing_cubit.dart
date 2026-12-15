import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/domain/domain.dart';
import 'package:nodorap/features/organizations/domain/domain.dart';

import 'billing_state.dart';

/// Cross-feature on purpose, the same way `MinuteParticipantPickerCubit`
/// depends on `ProjectsRepository`: [OrganizationsRepository] and
/// [ProfileRepository] are only needed to compute [BillingLoaded
/// .isOwner] (is the signed-in user the row in
/// `GET /organizations/{id}/members` with `is_owner: true`) — kept out
/// of [BillingRepository] itself to keep that module's own abstraction
/// self-contained.
@lazySingleton
class BillingCubit extends Cubit<BillingState> {
  BillingCubit(this._repository, this._organizations, this._profile)
      : super(const BillingState.initial());

  final BillingRepository _repository;
  final OrganizationsRepository _organizations;
  final ProfileRepository _profile;

  Future<void> load(String organizationId) async {
    emit(const BillingState.loading());

    final subscriptionResult = await _repository.getSubscription(
      organizationId,
    );
    await subscriptionResult.when(
      success: (subscription) async {
        final plansResult = await _repository.listPlans();
        final plans =
            plansResult.whenOrNull(success: (plans) => plans) ?? const <Plan>[];
        final currentPlan = plans.cast<Plan?>().firstWhere(
              (p) => p?.id == subscription.planId,
              orElse: () => null,
            );
        final isOwner = await _checkIsOwner(organizationId);

        emit(
          BillingState.loaded(
            subscription: subscription,
            currentPlan: currentPlan,
            plans: plans,
            isOwner: isOwner,
          ),
        );
      },
      failure: (failure) async => emit(BillingState.failure(failure)),
    );
  }

  Future<bool> _checkIsOwner(String organizationId) async {
    final profileResult = await _profile.getMyProfile();
    final myUserId = profileResult.whenOrNull(success: (p) => p.id);
    if (myUserId == null) return false;

    final membersResult = await _organizations.listMembers(organizationId);
    final members = membersResult.whenOrNull(success: (m) => m) ??
        const <OrganizationMember>[];
    return members.any((member) => member.userId == myUserId && member.isOwner);
  }
}
