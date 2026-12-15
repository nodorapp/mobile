import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/observations/domain/domain.dart';
import 'package:nodorap/features/observations/presentation/cubit/cubit.dart';

/// Bundles [ObservationFormScreen]'s constructor arguments into one
/// object, since go_router's `extra` only carries a single value — same
/// reasoning as projects' `ProjectFormArgs`.
class ObservationFormArgs {
  const ObservationFormArgs({required this.projectId, this.observation});

  final String projectId;
  final Observation? observation;
}

/// Create when [observation] is null, edit otherwise. [kind] can only be
/// set at creation — the backend's update request has no field for it,
/// so changing it later isn't possible through this API.
class ObservationFormScreen extends StatefulWidget {
  const ObservationFormScreen({
    super.key,
    required this.projectId,
    this.observation,
  });

  final String projectId;
  final Observation? observation;

  @override
  State<ObservationFormScreen> createState() => _ObservationFormScreenState();
}

class _ObservationFormScreenState extends State<ObservationFormScreen> {
  late String _kind = widget.observation?.kind ?? ObservationKinds.photoReport;
  late int? _classification = widget.observation?.classification;
  late final _commentController =
      TextEditingController(text: widget.observation?.comment ?? '');

  @override
  void initState() {
    super.initState();
    getIt<ObservationFormCubit>().reset();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    final observation = widget.observation;
    if (observation == null) {
      unawaited(
        getIt<ObservationFormCubit>().createObservation(
          projectId: widget.projectId,
          kind: _kind,
          comment: _commentController.text.trim(),
          classification: _classification,
        ),
      );
    } else {
      unawaited(
        getIt<ObservationFormCubit>().updateObservation(
          observation: observation,
          comment: _commentController.text.trim(),
          classification: _classification,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.observation != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? context.l10n.observationEditTitle
              : context.l10n.observationCreateTitle,
        ),
      ),
      body: BlocConsumer<ObservationFormCubit, ObservationFormState>(
        bloc: getIt<ObservationFormCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () => Navigator.of(context).pop(),
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, state) {
          final isSubmitting = state is ObservationFormSubmitting;

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isEditing) ...[
                  SegmentedButton<String>(
                    segments: [
                      ButtonSegment(
                        value: ObservationKinds.photoReport,
                        label: Text(context.l10n.observationKindPhotoReport),
                      ),
                      ButtonSegment(
                        value: ObservationKinds.fieldNote,
                        label: Text(context.l10n.observationKindFieldNote),
                      ),
                    ],
                    selected: {_kind},
                    onSelectionChanged: (selection) =>
                        setState(() => _kind = selection.first),
                  ),
                  const SizedBox(height: 16),
                ],
                TextField(
                  controller: _commentController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: context.l10n.observationCommentLabel,
                  ),
                ),
                const SizedBox(height: 16),
                Text(context.l10n.observationClassificationLabel),
                const SizedBox(height: 8),
                SegmentedButton<int?>(
                  segments: [
                    const ButtonSegment(value: null, label: Text('—')),
                    for (var i = 1; i <= 5; i++)
                      ButtonSegment(value: i, label: Text('$i')),
                  ],
                  selected: {_classification},
                  onSelectionChanged: (selection) =>
                      setState(() => _classification = selection.first),
                ),
                const SizedBox(height: 24),
                AppPrimaryButton(
                  label: context.l10n.observationSaveButton,
                  isLoading: isSubmitting,
                  onPressed: _submit,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
