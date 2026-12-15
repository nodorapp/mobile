import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/organizations/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Lists every organization the signed-in user belongs to and lets them
/// switch the active one (mobile Phase 5, `organizations: listar, cambiar
/// activa`). Switching itself is [ActiveOrgCubit.switchOrganization] —
/// this screen only loads the list and reacts to that cubit's result.
class OrganizationsScreen extends StatefulWidget {
  const OrganizationsScreen({super.key});

  @override
  State<OrganizationsScreen> createState() => _OrganizationsScreenState();
}

class _OrganizationsScreenState extends State<OrganizationsScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(getIt<OrganizationsListCubit>().load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.organizationsTitle)),
      body: BlocConsumer<ActiveOrgCubit, ActiveOrgState>(
        bloc: getIt<ActiveOrgCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, activeOrgState) {
          final isSwitching = activeOrgState is ActiveOrgLoading;
          final activeOrganizationId = activeOrgState.whenOrNull(
            loaded: (organizationId) => organizationId,
          );

          return BlocBuilder<OrganizationsListCubit, OrganizationsListState>(
            bloc: getIt<OrganizationsListCubit>(),
            builder: (context, listState) {
              return listState.when(
                initial: () => const Center(child: CircularProgressIndicator()),
                loading: () => const Center(child: CircularProgressIndicator()),
                failure: (failure) => Center(child: Text(failure.message)),
                loaded: (organizations) => organizations.isEmpty
                    ? Center(child: Text(context.l10n.organizationsEmpty))
                    : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          AppGroupedCard(
                            children: [
                              for (final organization in organizations)
                                ListTile(
                                  title: Text(organization.name),
                                  trailing:
                                      organization.id == activeOrganizationId
                                          ? Icon(
                                              Icons.check_circle,
                                              color: context.primaryColor,
                                            )
                                          : null,
                                  enabled: !isSwitching &&
                                      organization.id != activeOrganizationId,
                                  onTap: () => getIt<ActiveOrgCubit>()
                                      .switchOrganization(organization.id),
                                ),
                            ],
                          ),
                        ],
                      ),
              );
            },
          );
        },
      ),
    );
  }
}
