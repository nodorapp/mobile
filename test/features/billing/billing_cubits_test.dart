import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/billing.dart';
import 'package:nodorap/features/organizations/organizations.dart';

class _FakeBillingRepository implements BillingRepository {
  List<Plan> plans = const [];
  Subscription? subscription;
  AppFailure? subscriptionFailure;
  AppFailure? checkoutFailure;
  String? lastCheckoutPlanId;
  String? lastCheckoutBillingCycle;

  @override
  Future<Result<List<Plan>, AppFailure>> listPlans() async {
    return Result.success(plans);
  }

  @override
  Future<Result<Subscription, AppFailure>> getSubscription(
    String organizationId,
  ) async {
    if (subscriptionFailure != null) {
      return Result.failure(subscriptionFailure!);
    }
    return Result.success(subscription!);
  }

  @override
  Future<Result<String, AppFailure>> createCheckoutLink({
    required String organizationId,
    required String planId,
    required String billingCycle,
  }) async {
    lastCheckoutPlanId = planId;
    lastCheckoutBillingCycle = billingCycle;
    if (checkoutFailure != null) return Result.failure(checkoutFailure!);
    return const Result.success('https://api.example/billing/checkout/tok');
  }
}

class _FakeOrganizationsRepository implements OrganizationsRepository {
  List<OrganizationMember> members = const [];

  @override
  Future<Result<List<OrganizationSummary>, AppFailure>>
      listMyOrganizations() async {
    return const Result.success([]);
  }

  @override
  Future<Result<List<OrganizationMember>, AppFailure>> listMembers(
    String organizationId,
  ) async {
    return Result.success(members);
  }
}

class _FakeProfileRepository implements ProfileRepository {
  @override
  Future<Result<UserProfile, AppFailure>> getMyProfile() async {
    return const Result.success(
      UserProfile(
        id: 'user-1',
        email: 'a@test.dev',
        displayName: 'A',
        phone: '',
        avatarUrl: '',
      ),
    );
  }

  @override
  Future<Result<UserProfile, AppFailure>> switchActiveOrganization(
    String organizationId,
  ) =>
      throw UnimplementedError();
}

void main() {
  late _FakeBillingRepository repository;
  late _FakeOrganizationsRepository organizationsRepository;

  setUp(() {
    repository = _FakeBillingRepository();
    organizationsRepository = _FakeOrganizationsRepository();
  });

  group('BillingCubit —', () {
    test('loads the subscription, current plan, and owner status', () async {
      repository.subscription = const Subscription(
        id: 'sub-1',
        organizationId: 'org-1',
        planId: 'plan-pro',
        status: SubscriptionStatuses.active,
        cancelAtPeriodEnd: false,
      );
      repository.plans = const [
        Plan(id: 'plan-pro', slug: 'pro', name: 'Pro', monthlyPriceCents: 9900),
      ];
      organizationsRepository.members = const [
        OrganizationMember(
          userId: 'user-1',
          email: 'a@test.dev',
          name: 'A',
          roleId: 'role-owner',
          roleName: 'owner',
          isOwner: true,
        ),
      ];
      final cubit = BillingCubit(
        repository,
        organizationsRepository,
        _FakeProfileRepository(),
      );

      await cubit.load('org-1');

      final state = cubit.state as BillingLoaded;
      expect(state.currentPlan?.name, 'Pro');
      expect(state.isOwner, isTrue);
    });

    test('isOwner is false when the member list has no match', () async {
      repository.subscription = const Subscription(
        id: 'sub-1',
        organizationId: 'org-1',
        planId: 'plan-free',
        status: SubscriptionStatuses.active,
        cancelAtPeriodEnd: false,
      );
      organizationsRepository.members = const [
        OrganizationMember(
          userId: 'user-2',
          email: 'b@test.dev',
          name: 'B',
          roleId: 'role-owner',
          roleName: 'owner',
          isOwner: true,
        ),
      ];
      final cubit = BillingCubit(
        repository,
        organizationsRepository,
        _FakeProfileRepository(),
      );

      await cubit.load('org-1');

      final state = cubit.state as BillingLoaded;
      expect(state.isOwner, isFalse);
    });

    test('surfaces a subscription failure', () async {
      repository.subscriptionFailure = const ServerFailure(message: 'nope');
      final cubit = BillingCubit(
        repository,
        organizationsRepository,
        _FakeProfileRepository(),
      );

      await cubit.load('org-1');

      expect(cubit.state, isA<BillingFailureState>());
    });
  });

  group('CheckoutCubit —', () {
    test('createCheckoutLink forwards the plan and cycle, reaches success',
        () async {
      final cubit = CheckoutCubit(repository);

      await cubit.createCheckoutLink(
        organizationId: 'org-1',
        planId: 'plan-pro',
        billingCycle: 'annual',
      );

      expect(cubit.state, isA<CheckoutSuccess>());
      expect(repository.lastCheckoutPlanId, 'plan-pro');
      expect(repository.lastCheckoutBillingCycle, 'annual');
    });

    test('surfaces a repository failure', () async {
      repository.checkoutFailure = const ServerFailure(message: 'nope');
      final cubit = CheckoutCubit(repository);

      await cubit.createCheckoutLink(
        organizationId: 'org-1',
        planId: 'plan-pro',
        billingCycle: 'monthly',
      );

      expect(cubit.state, isA<CheckoutFailureState>());
    });
  });
}
