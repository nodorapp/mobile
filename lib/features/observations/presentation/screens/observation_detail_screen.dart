import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';
import 'package:nodorap/features/observations/presentation/cubit/cubit.dart';
import 'package:nodorap/features/observations/presentation/screens/observation_form_screen.dart';

/// Edit/hide/photos all require [Observation.serverId] — an observation
/// that hasn't synced yet only shows a "pending" notice instead, since
/// none of them have anything to act on server-side yet (same reasoning
/// as `ProjectDetailScreen`).
class ObservationDetailScreen extends StatefulWidget {
  const ObservationDetailScreen({super.key, required this.observation});

  final Observation observation;

  @override
  State<ObservationDetailScreen> createState() =>
      _ObservationDetailScreenState();
}

class _ObservationDetailScreenState extends State<ObservationDetailScreen> {
  @override
  void initState() {
    super.initState();
    getIt<ObservationDetailCubit>().reset();
  }

  Future<void> _confirmHide(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.observationHideConfirmTitle),
        content: Text(context.l10n.observationHideConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.observationHideCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.observationHideConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    unawaited(
      getIt<ObservationDetailCubit>().hideObservation(widget.observation),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSynced = widget.observation.serverId != null;

    return BlocConsumer<ObservationDetailCubit, ObservationDetailState>(
      bloc: getIt<ObservationDetailCubit>(),
      listener: (context, state) {
        state.whenOrNull(
          hidden: () => Navigator.of(context).pop(),
          failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(failure.message)),
          ),
        );
      },
      builder: (context, state) {
        final isHiding = state is ObservationDetailHiding;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              widget.observation.kind == ObservationKinds.photoReport
                  ? context.l10n.observationKindPhotoReport
                  : context.l10n.observationKindFieldNote,
            ),
            actions: isSynced
                ? [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      tooltip: context.l10n.observationEditTitle,
                      onPressed: () => context.push(
                        AppRoutes.observationForm,
                        extra: ObservationFormArgs(
                          projectId: widget.observation.projectId,
                          observation: widget.observation,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: isHiding
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.visibility_off_outlined),
                      tooltip: context.l10n.observationHideConfirm,
                      onPressed: isHiding ? null : () => _confirmHide(context),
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
                    context.l10n.observationPendingSync,
                    style: context.bodyMedium,
                  ),
                if (widget.observation.comment?.isNotEmpty == true)
                  Text(widget.observation.comment!),
                if (widget.observation.classification != null)
                  Text(
                    context.l10n.observationClassificationValue(
                      widget.observation.classification!,
                    ),
                  ),
                const SizedBox(height: 24),
                if (isSynced)
                  OutlinedButton(
                    onPressed: () => context.push(
                      AppRoutes.observationMedia,
                      extra: widget.observation.serverId,
                    ),
                    child: Text(context.l10n.observationMediaTitle),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
