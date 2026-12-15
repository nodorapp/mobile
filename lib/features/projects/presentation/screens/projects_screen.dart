import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/presentation/screens/project_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Lists every locally-known project for [organizationId] — reads purely
/// from the local database (mobile Phase 5, part 2), so this renders
/// something useful even fully offline. Pull-to-refresh still asks
/// [SyncEngine] for a fresh round, for whoever wants the latest without
/// waiting for its 30s timer.
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key, required this.organizationId});

  final String organizationId;

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  @override
  void initState() {
    super.initState();
    getIt<ProjectsListCubit>().watch(widget.organizationId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.projectsTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(
          AppRoutes.projectForm,
          extra: ProjectFormArgs(organizationId: widget.organizationId),
        ),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ProjectsListCubit, ProjectsListState>(
        bloc: getIt<ProjectsListCubit>(),
        builder: (context, state) {
          final projects = state.whenOrNull(loaded: (projects) => projects);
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
                      AppGroupedCard(
                        children: [
                          for (final project in projects)
                            ListTile(
                              title: Text(project.name),
                              subtitle: project.serverId == null
                                  ? Text(
                                      context.l10n.projectPendingSync,
                                      style: TextStyle(
                                        color: context.warningColor,
                                      ),
                                    )
                                  : null,
                              onTap: () => context.push(
                                AppRoutes.projectDetail,
                                extra: project,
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
