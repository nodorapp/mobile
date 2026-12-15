import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

/// Lists every locally-known minute for [project] — same offline-first
/// reasoning as `ProjectsScreen`/`ObservationsScreen`/`ChecklistsScreen`.
/// Creating a new minute needs [Project.serverId] (to load the member
/// list participants are picked from), so the FAB is only enabled once
/// the project itself has synced.
class MinutesScreen extends StatefulWidget {
  const MinutesScreen({super.key, required this.project});

  final Project project;

  @override
  State<MinutesScreen> createState() => _MinutesScreenState();
}

class _MinutesScreenState extends State<MinutesScreen> {
  @override
  void initState() {
    super.initState();
    getIt<MinutesListCubit>().watch(widget.project.id);
  }

  void _onCreatePressed(BuildContext context) {
    if (widget.project.serverId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.minuteProjectNotSynced)),
      );
      return;
    }
    context.push(AppRoutes.minuteForm, extra: widget.project);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.minutesTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onCreatePressed(context),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<MinutesListCubit, MinutesListState>(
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
      ),
    );
  }
}
