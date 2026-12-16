import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/presentation/cubit/cubit.dart';
import 'package:nodorap/features/checklists/presentation/screens/checklist_detail_screen.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

/// The list body for [project]'s checklists — split out of
/// [ChecklistsScreen] so [ProjectDetailScreen] can embed it directly in
/// one of its tabs without a second, nested `Scaffold`/`AppBar`.
class ChecklistsListView extends StatefulWidget {
  const ChecklistsListView({super.key, required this.project});

  final Project project;

  @override
  State<ChecklistsListView> createState() => _ChecklistsListViewState();
}

class _ChecklistsListViewState extends State<ChecklistsListView> {
  @override
  void initState() {
    super.initState();
    getIt<ChecklistsListCubit>().watch(widget.project.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChecklistsListCubit, ChecklistsListState>(
      bloc: getIt<ChecklistsListCubit>(),
      builder: (context, state) {
        final checklists = state.whenOrNull(loaded: (checklists) => checklists);
        if (checklists == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (checklists.isEmpty) {
          return Center(child: Text(context.l10n.checklistsEmpty));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppGroupedCard(
              children: [
                for (final checklist in checklists)
                  ListTile(
                    title: Text(
                      checklist.location?.isNotEmpty == true
                          ? checklist.location!
                          : context.l10n.checklistNoLocation,
                    ),
                    subtitle: checklist.serverId == null
                        ? Text(
                            context.l10n.checklistPendingSync,
                            style: TextStyle(color: context.warningColor),
                          )
                        : checklist.isFinished
                            ? Text(
                                context.l10n.checklistFinishedBadge,
                                style: TextStyle(color: context.successColor),
                              )
                            : null,
                    onTap: () => context.push(
                      AppRoutes.checklistDetail,
                      extra: ChecklistDetailArgs(
                        checklist: checklist,
                        organizationId: widget.project.organizationId,
                      ),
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

/// Lists every locally-known checklist for [project] — same offline-
/// first reasoning as `HomeScreen`/`ObservationsScreen`: reads
/// [AppDatabase] directly.
class ChecklistsScreen extends StatelessWidget {
  const ChecklistsScreen({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.checklistsTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(
          AppRoutes.checklistTemplatePicker,
          extra: project,
        ),
        child: const Icon(Icons.add),
      ),
      body: ChecklistsListView(project: project),
    );
  }
}
