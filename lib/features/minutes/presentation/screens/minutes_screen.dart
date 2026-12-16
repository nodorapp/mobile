import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

/// The list body for [project]'s minutes — split out of [MinutesScreen]
/// so [ProjectDetailScreen] can embed it directly in one of its tabs
/// without a second, nested `Scaffold`/`AppBar`.
class MinutesListView extends StatefulWidget {
  const MinutesListView({super.key, required this.project});

  final Project project;

  @override
  State<MinutesListView> createState() => _MinutesListViewState();
}

class _MinutesListViewState extends State<MinutesListView> {
  @override
  void initState() {
    super.initState();
    getIt<MinutesListCubit>().watch(widget.project.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MinutesListCubit, MinutesListState>(
      bloc: getIt<MinutesListCubit>(),
      builder: (context, state) {
        final minutes = state.whenOrNull(loaded: (minutes) => minutes);
        if (minutes == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (minutes.isEmpty) {
          return Center(child: Text(context.l10n.minutesEmpty));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppGroupedCard(
              children: [
                for (final minute in minutes)
                  ListTile(
                    title: Text(minute.topic),
                    subtitle: minute.serverId == null
                        ? Text(
                            context.l10n.minutePendingSync,
                            style: TextStyle(color: context.warningColor),
                          )
                        : minute.isFinished
                            ? Text(
                                context.l10n.minuteFinishedBadge,
                                style: TextStyle(color: context.successColor),
                              )
                            : null,
                    onTap: () => context.push(
                      AppRoutes.minuteDetail,
                      extra: minute,
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Lists every locally-known minute for [project] — same offline-first
/// reasoning as `HomeScreen`/`ObservationsScreen`/`ChecklistsScreen`.
/// Creating a new minute needs [Project.serverId] (to load the member
/// list participants are picked from), so the FAB is only enabled once
/// the project itself has synced.
class MinutesScreen extends StatelessWidget {
  const MinutesScreen({super.key, required this.project});

  final Project project;

  void _onCreatePressed(BuildContext context) {
    if (project.serverId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.minuteProjectNotSynced)),
      );
      return;
    }
    context.push(AppRoutes.minuteForm, extra: project);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.minutesTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onCreatePressed(context),
        child: const Icon(Icons.add),
      ),
      body: MinutesListView(project: project),
    );
  }
}
