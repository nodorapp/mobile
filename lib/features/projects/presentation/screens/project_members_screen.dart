import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Lists a project's members and lets a manager remove one
/// (`project.manage_team`, ADR-0030). Adding a member or changing a
/// member's role needs a project-scope role picker (`manager`,
/// `collaborator`, `inspector`, `observer`) that the backend doesn't
/// expose to anyone without the organization-wide `role.manage`
/// permission yet (`GET /organizations/{id}/roles` only returns custom
/// roles, and is gated on that permission) — out of scope here until
/// that's resolved.
class ProjectMembersScreen extends StatefulWidget {
  const ProjectMembersScreen({super.key, required this.projectServerId});

  final String projectServerId;

  @override
  State<ProjectMembersScreen> createState() => _ProjectMembersScreenState();
}

class _ProjectMembersScreenState extends State<ProjectMembersScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(getIt<ProjectMembersCubit>().load(widget.projectServerId));
  }

  Future<void> _confirmRemove(BuildContext context, String userId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.projectRemoveMemberConfirmTitle),
        content: Text(context.l10n.projectRemoveMemberConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.projectDeleteCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.projectDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    unawaited(
      getIt<ProjectMembersCubit>().removeMember(
        projectServerId: widget.projectServerId,
        userId: userId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.projectMembersTitle)),
      body: BlocConsumer<ProjectMembersCubit, ProjectMembersState>(
        bloc: getIt<ProjectMembersCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            failure: (failure) => Center(child: Text(failure.message)),
            loaded: (members) => members.isEmpty
                ? Center(child: Text(context.l10n.projectMembersEmpty))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      AppGroupedCard(
                        children: [
                          for (final member in members)
                            ListTile(
                              title: Text(member.name),
                              subtitle: Text(
                                '${member.email} · ${member.roleName}',
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.person_remove_outlined,
                                ),
                                tooltip: context
                                    .l10n.projectRemoveMemberConfirmTitle,
                                onPressed: () =>
                                    _confirmRemove(context, member.userId),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
