import 'dart:async';
import 'dart:convert';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/presentation/screens/project_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// Post-login landing screen — the active organization's project
/// dashboard. Org switching, tickets, billing, and account-level actions
/// are infrequent next to projects, so they live in the [Drawer] rather
/// than competing for the same prominence; see [ProjectDetailScreen] for
/// the other half of the nav model, a bottom bar reserved for fast
/// switching between a single project's own sub-sections.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _watchedOrganizationId;
  StreamSubscription<bool>? _reconnectSubscription;

  @override
  void initState() {
    super.initState();
    getIt<OrganizationsListCubit>().load();
    // This runs the instant the app launches (unlike OrganizationsScreen's
    // own call to the same cubit, opened well after cold start) — it can
    // race the OS's own network stack same as ActiveOrgCubit's landing
    // call used to; retry once connectivity is confirmed, same fix.
    _reconnectSubscription =
        getIt<INetworkService>().onConnectivityChanged.listen((connected) {
      if (connected) getIt<OrganizationsListCubit>().load();
    });
  }

  @override
  void dispose() {
    unawaited(_reconnectSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActiveOrgCubit, ActiveOrgState>(
      bloc: getIt<ActiveOrgCubit>(),
      builder: (context, activeOrgState) {
        final organizationId =
            activeOrgState.whenOrNull(loaded: (organizationId) {
          if (organizationId != null &&
              _watchedOrganizationId != organizationId) {
            _watchedOrganizationId = organizationId;
            getIt<ProjectsListCubit>().watch(organizationId);
          }
          return organizationId;
        });

        return Scaffold(
          appBar: AppBar(
            title: BlocBuilder<OrganizationsListCubit, OrganizationsListState>(
              bloc: getIt<OrganizationsListCubit>(),
              builder: (context, listState) {
                final orgName = listState.whenOrNull(
                  loaded: (organizations) {
                    for (final organization in organizations) {
                      if (organization.id == organizationId) {
                        return organization.name;
                      }
                    }
                    return null;
                  },
                );
                return Text(orgName ?? context.l10n.projectsTitle);
              },
            ),
          ),
          drawer: const _HomeDrawer(),
          floatingActionButton: organizationId == null
              ? null
              : FloatingActionButton(
                  onPressed: () => context.push(
                    AppRoutes.projectForm,
                    extra: ProjectFormArgs(organizationId: organizationId),
                  ),
                  child: const Icon(Icons.add),
                ),
          body: organizationId == null
              ? const Center(child: CircularProgressIndicator())
              : BlocBuilder<ProjectsListCubit, ProjectsListState>(
                  bloc: getIt<ProjectsListCubit>(),
                  builder: (context, state) {
                    final projects =
                        state.whenOrNull(loaded: (projects) => projects);
                    if (projects == null) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return RefreshIndicator(
                      onRefresh: getIt<SyncEngine>().triggerSync,
                      child: projects.isEmpty
                          ? ListView(
                              children: [
                                const SizedBox(height: 120),
                                Center(child: Text(context.l10n.projectsEmpty)),
                              ],
                            )
                          : ListView(
                              padding: const EdgeInsets.all(16),
                              children: [
                                for (final project in projects)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: _ProjectCard(project: project),
                                  ),
                              ],
                            ),
                    );
                  },
                ),
        );
      },
    );
  }
}

/// A project's card on the dashboard — everything the card displays
/// (status, address, investment, surface area) is read straight off
/// [Project]; the two "needs attention" counts come from live, local-only
/// streams (`ProjectsRepository.watchOpenObservationsCount` /
/// `watchActiveChecklistsCount`), same offline-first reasoning as the
/// project list itself.
class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  String? _formattedAddress() {
    if (project.addressJson == null) return null;
    try {
      final decoded = jsonDecode(project.addressJson!);
      if (decoded is String && decoded.isNotEmpty) return decoded;
      if (decoded is Map) {
        final parts = decoded.values.whereType<String>().where(
              (v) => v.isNotEmpty,
            );
        if (parts.isNotEmpty) return parts.join(', ');
      }
    } on FormatException {
      // Opaque, server-set JSON (no fixed shape on either side) — if it
      // doesn't decode cleanly, just show nothing rather than guess.
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final address = _formattedAddress();
    final currencyFormat =
        NumberFormat.currency(symbol: r'$', decimalDigits: 0);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push(AppRoutes.projectDetail, extra: project),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      project.name,
                      style: context.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (project.isFinished)
                    Chip(
                      label: Text(context.l10n.projectFinishedBadge),
                      avatar: const Icon(Icons.check_circle_outline, size: 16),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                ],
              ),
              if (project.serverId == null) ...[
                const SizedBox(height: 4),
                Text(
                  context.l10n.projectPendingSync,
                  style:
                      context.bodySmall.copyWith(color: context.warningColor),
                ),
              ],
              if (address != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined,
                        size: 16, color: context.mutedTextColor),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        address,
                        style: context.bodySmall
                            .copyWith(color: context.mutedTextColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              if (project.investmentAmount != null ||
                  project.surfaceArea != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (project.investmentAmount != null)
                      Text(
                        currencyFormat.format(project.investmentAmount),
                        style: context.bodyMedium,
                      ),
                    if (project.investmentAmount != null &&
                        project.surfaceArea != null)
                      const SizedBox(width: 16),
                    if (project.surfaceArea != null)
                      Text(
                        '${project.surfaceArea!.toStringAsFixed(0)} m²',
                        style: context.bodyMedium,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              _ProjectProgressIndicator(projectId: project.id),
            ],
          ),
        ),
      ),
    );
  }
}

/// Priority fallback for a project card's single bottom-row signal: the
/// latest logged progress snapshot (plus a trend arrow once there are at
/// least two) when one exists — never a checklist-completion ring stuck
/// at 0% forever for a project that simply never adopted checklists;
/// else the existing active-checklists count, but only when the project
/// actually has one; else nothing, same as the card already does for
/// address/investment/surface area.
class _ProjectProgressIndicator extends StatelessWidget {
  const _ProjectProgressIndicator({required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ProjectProgressSnapshot>>(
      stream: getIt<ProjectsRepository>().watchProgressSnapshots(projectId),
      builder: (context, snapshot) {
        final snapshots = snapshot.data ?? const [];
        if (snapshots.isNotEmpty) {
          final latest = snapshots.last;
          final trend = snapshots.length >= 2
              ? latest.percent - snapshots[snapshots.length - 2].percent
              : 0;

          return Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.projectProgressCardLabel(latest.percent),
                  style: context.labelMedium,
                ),
              ),
              if (trend != 0)
                Icon(
                  trend > 0 ? Icons.trending_up : Icons.trending_down,
                  size: 16,
                  color: trend > 0
                      ? context.successColor
                      : context.warningColor,
                ),
            ],
          );
        }

        return StreamBuilder<int>(
          stream: getIt<ProjectsRepository>()
              .watchActiveChecklistsCount(projectId),
          builder: (context, checklistSnapshot) {
            final count = checklistSnapshot.data ?? 0;
            if (count == 0) return const SizedBox.shrink();
            return _StatBadge(
              label: context.l10n.projectActiveChecklistsCount(count),
              isAttention: true,
            );
          },
        );
      },
    );
  }
}

class _StatBadge extends StatelessWidget {
  const _StatBadge({required this.label, required this.isAttention});

  final String label;
  final bool isAttention;

  @override
  Widget build(BuildContext context) {
    final color = isAttention ? context.warningColor : context.mutedTextColor;
    return Text(
      label,
      style: context.labelMedium.copyWith(color: color),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Secondary, infrequent navigation — org switch, tickets, billing,
/// appearance, sign out — kept out of the dashboard's main flow per the
/// product call that swapping org (or checking billing) isn't something
/// a field crew does often enough to deserve equal footing with Projects.
class _HomeDrawer extends StatelessWidget {
  const _HomeDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: BlocBuilder<AuthCubit, AuthState>(
          bloc: getIt<AuthCubit>(),
          builder: (context, state) {
            final isLoggingOut = state is AuthLoading;
            final signedInEmail = state.whenOrNull(
              success: (user) => user.email,
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Text(
                    signedInEmail ?? context.l10n.homeSignedIn,
                    style: context.titleMedium,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.business_rounded),
                  title: Text(context.l10n.organizationsTitle),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.push(AppRoutes.organizations);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.support_agent_rounded),
                  title: Text(context.l10n.ticketsTitle),
                  onTap: () {
                    final organizationId = getIt<ActiveOrgCubit>()
                        .state
                        .whenOrNull(loaded: (organizationId) => organizationId);
                    if (organizationId == null) return;
                    Navigator.of(context).pop();
                    context.push(AppRoutes.tickets, extra: organizationId);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.credit_card_rounded),
                  title: Text(context.l10n.billingTitle),
                  onTap: () {
                    final organizationId = getIt<ActiveOrgCubit>()
                        .state
                        .whenOrNull(loaded: (organizationId) => organizationId);
                    if (organizationId == null) return;
                    Navigator.of(context).pop();
                    context.push(AppRoutes.billing, extra: organizationId);
                  },
                ),
                const Divider(),
                BlocBuilder<ThemeModeCubit, ThemeMode>(
                  bloc: getIt<ThemeModeCubit>(),
                  builder: (context, themeMode) {
                    final isDark = themeMode == ThemeMode.dark ||
                        (themeMode == ThemeMode.system &&
                            MediaQuery.platformBrightnessOf(context) ==
                                Brightness.dark);

                    return SwitchListTile.adaptive(
                      secondary: const Icon(Icons.dark_mode_rounded),
                      title: Text(context.l10n.homeDarkMode),
                      value: isDark,
                      onChanged: (value) =>
                          getIt<ThemeModeCubit>().setThemeMode(
                        value ? ThemeMode.dark : ThemeMode.light,
                      ),
                    );
                  },
                ),
                const Spacer(),
                const Divider(),
                ListTile(
                  leading:
                      Icon(Icons.logout_rounded, color: context.errorColor),
                  title: Text(
                    context.l10n.homeSignOut,
                    style: TextStyle(color: context.errorColor),
                  ),
                  trailing: isLoggingOut
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap:
                      isLoggingOut ? null : () => getIt<AuthCubit>().logout(),
                ),
                const SizedBox(height: 8),
              ],
            );
          },
        ),
      ),
    );
  }
}
