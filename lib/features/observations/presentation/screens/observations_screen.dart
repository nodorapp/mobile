import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/presentation/cubit/cubit.dart';
import 'package:nodorap/features/observations/presentation/screens/observation_form_screen.dart';

/// The list body for [projectId]'s observations — split out of
/// [ObservationsScreen] so [ProjectDetailScreen] can embed it directly in
/// one of its tabs without a second, nested `Scaffold`/`AppBar`.
class ObservationsListView extends StatefulWidget {
  const ObservationsListView({super.key, required this.projectId});

  final String projectId;

  @override
  State<ObservationsListView> createState() => _ObservationsListViewState();
}

class _ObservationsListViewState extends State<ObservationsListView> {
  @override
  void initState() {
    super.initState();
    getIt<ObservationsListCubit>().watch(widget.projectId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ObservationsListCubit, ObservationsListState>(
      bloc: getIt<ObservationsListCubit>(),
      builder: (context, state) {
        final observations =
            state.whenOrNull(loaded: (observations) => observations);
        if (observations == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final visible =
            observations.where((o) => !o.isHidden).toList(growable: false);
        if (visible.isEmpty) {
          return Center(child: Text(context.l10n.observationsEmpty));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppGroupedCard(
              dividerIndent: 56,
              children: [
                for (final observation in visible)
                  ListTile(
                    leading: Icon(
                      observation.kind == 'photo_report'
                          ? Icons.photo_camera_outlined
                          : Icons.notes_outlined,
                    ),
                    title: Text(
                      observation.comment?.isNotEmpty == true
                          ? observation.comment!
                          : context.l10n.observationNoComment,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: observation.serverId == null
                        ? Text(
                            context.l10n.observationPendingSync,
                            style: TextStyle(color: context.warningColor),
                          )
                        : null,
                    onTap: () => context.push(
                      AppRoutes.observationDetail,
                      extra: observation,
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

/// Lists every locally-known observation for [projectId] — same
/// offline-first reasoning as [HomeScreen]: reads [AppDatabase]
/// directly, so this is live and useful with no connection at all.
class ObservationsScreen extends StatelessWidget {
  const ObservationsScreen({super.key, required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.observationsTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(
          AppRoutes.observationForm,
          extra: ObservationFormArgs(projectId: projectId),
        ),
        child: const Icon(Icons.add),
      ),
      body: ObservationsListView(projectId: projectId),
    );
  }
}
