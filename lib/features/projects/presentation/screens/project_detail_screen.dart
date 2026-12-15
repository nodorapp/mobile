import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/presentation/screens/project_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Edit/delete/members all require [Project.serverId] — a project that
/// hasn't synced yet only shows a "pending" notice instead of those
/// actions, since none of them have anything to act on server-side yet.
class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  @override
  void initState() {
    super.initState();
    getIt<ProjectDetailCubit>().reset();
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.projectDeleteConfirmTitle),
        content: Text(context.l10n.projectDeleteConfirmMessage),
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
    if (confirmed != true || !context.mounted) return;

    unawaited(getIt<ProjectDetailCubit>().deleteProject(widget.project));
  }

  @override
  Widget build(BuildContext context) {
    final isSynced = widget.project.serverId != null;

    return BlocConsumer<ProjectDetailCubit, ProjectDetailState>(
      bloc: getIt<ProjectDetailCubit>(),
      listener: (context, state) {
        state.whenOrNull(
          deleted: () => Navigator.of(context).pop(),
          failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(failure.message)),
          ),
        );
      },
      builder: (context, state) {
        final isDeleting = state is ProjectDetailDeleting;

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.project.name),
            actions: isSynced
                ? [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      tooltip: context.l10n.projectEditTitle,
                      onPressed: () => context.push(
                        AppRoutes.projectForm,
                        extra: ProjectFormArgs(
                          organizationId: widget.project.organizationId,
                          project: widget.project,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: isDeleting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.delete_outline),
                      tooltip: context.l10n.projectDeleteConfirm,
                      onPressed:
                          isDeleting ? null : () => _confirmDelete(context),
                    ),
                  ]
                : null,
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isSynced)
                  Text(
                    context.l10n.projectPendingSync,
                    style: context.bodyMedium,
                  ),
                if (widget.project.isFinished)
                  Text(
                    context.l10n.projectFinishedBadge,
                    style: context.bodyMedium,
                  ),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () => context.push(
                    AppRoutes.observations,
                    extra: widget.project.id,
                  ),
                  child: Text(context.l10n.observationsTitle),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => context.push(
                    AppRoutes.checklists,
                    extra: widget.project,
                  ),
                  child: Text(context.l10n.checklistsTitle),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => context.push(
                    AppRoutes.minutes,
                    extra: widget.project,
                  ),
                  child: Text(context.l10n.minutesTitle),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => context.push(
                    AppRoutes.documents,
                    extra: widget.project,
                  ),
                  child: Text(context.l10n.documentsTitle),
                ),
                if (isSynced) ...[
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => context.push(
                      AppRoutes.projectMembers,
                      extra: widget.project.serverId,
                    ),
                    child: Text(context.l10n.projectMembersTitle),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
