import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/billing/domain/domain.dart';
import 'package:nodorap/features/billing/presentation/cubit/cubit.dart';
import 'package:url_launcher/url_launcher.dart';

/// Read-only subscription view + (owner-only) upgrade flow. There's no
/// live usage/entitlements figure to show here — see
/// `BillingRepository`'s doc on why — only each plan's configured
/// limits.
class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key, required this.organizationId});

  final String organizationId;

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(getIt<BillingCubit>().load(widget.organizationId));
  }

  String _formatPrice(int cents) => '\$${(cents / 100).toStringAsFixed(2)}';

  String _limitLabel(BuildContext context, int? limit) {
    return limit == null
        ? context.l10n.billingLimitUnlimited
        : limit.toString();
  }

  Future<void> _startUpgrade(Plan plan) async {
    final billingCycle = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.billingChooseCycleTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('monthly'),
            child: Text(
              context.l10n
                  .billingMonthlyOption(_formatPrice(plan.monthlyPriceCents)),
            ),
          ),
          if (plan.annualPriceCents != null)
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop('annual'),
              child: Text(
                context.l10n
                    .billingAnnualOption(_formatPrice(plan.annualPriceCents!)),
              ),
            ),
        ],
      ),
    );
    if (billingCycle == null || !mounted) return;

    getIt<CheckoutCubit>().reset();
    unawaited(
      getIt<CheckoutCubit>().createCheckoutLink(
        organizationId: widget.organizationId,
        planId: plan.id,
        billingCycle: billingCycle,
      ),
    );
  }

  Future<void> _openCheckout(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.inAppBrowserView);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.billingTitle)),
      body: BlocListener<CheckoutCubit, CheckoutState>(
        bloc: getIt<CheckoutCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: (checkoutUrl) => unawaited(_openCheckout(checkoutUrl)),
            failure: (failure) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(failure.message))),
          );
        },
        child: BlocBuilder<BillingCubit, BillingState>(
          bloc: getIt<BillingCubit>(),
          builder: (context, state) {
            final failure = state.whenOrNull(failure: (f) => f);
            if (failure != null) {
              return Center(child: Text(failure.message));
            }
            final loaded = state is BillingLoaded ? state : null;
            if (loaded == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                  child: Text(
                    context.l10n.billingCurrentPlanTitle,
                    style: context.labelMedium,
                  ),
                ),
                AppGroupedCard(
                  children: [
                    ListTile(
                      title: Text(
                        loaded.currentPlan?.name ?? loaded.subscription.planId,
                      ),
                      subtitle: Text(loaded.subscription.status),
                      trailing: loaded.subscription.cancelAtPeriodEnd
                          ? Text(context.l10n.billingCancelAtPeriodEnd)
                          : null,
                    ),
                    if (loaded.currentPlan != null)
                      ListTile(
                        title: Text(
                          context.l10n.billingLimitsSummary(
                            _limitLabel(
                              context,
                              loaded.currentPlan!.projectsLimit,
                            ),
                            _limitLabel(
                              context,
                              loaded.currentPlan!.usersLimit,
                            ),
                            _limitLabel(
                              context,
                              loaded.currentPlan!.storageLimitGb,
                            ),
                            _limitLabel(
                                context, loaded.currentPlan!.photoLimit),
                          ),
                          style: context.bodySmall,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                  child: Text(
                    context.l10n.billingPlansTitle,
                    style: context.labelMedium,
                  ),
                ),
                AppGroupedCard(
                  children: [
                    for (final plan in loaded.plans)
                      BlocBuilder<CheckoutCubit, CheckoutState>(
                        bloc: getIt<CheckoutCubit>(),
                        builder: (context, checkoutState) {
                          final isSubmitting =
                              checkoutState is CheckoutSubmitting;
                          return ListTile(
                            title: Text(plan.name),
                            subtitle:
                                Text(_formatPrice(plan.monthlyPriceCents)),
                            trailing: !loaded.isOwner ||
                                    plan.id == loaded.subscription.planId
                                ? null
                                : TextButton(
                                    onPressed: isSubmitting
                                        ? null
                                        : () => _startUpgrade(plan),
                                    child: Text(
                                      context.l10n.billingUpgradeButton,
                                    ),
                                  ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
