import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';
import 'package:nodorap/features/minutes/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

class _PointRow {
  _PointRow()
      : pointController = TextEditingController(),
        conclusionController = TextEditingController();

  final TextEditingController pointController;
  final TextEditingController conclusionController;

  void dispose() {
    pointController.dispose();
    conclusionController.dispose();
  }
}

/// Creating a minute needs [project] to already have a
/// [Project.serverId] — enforced by `MinutesScreen` before navigating
/// here, since the participant list comes from
/// `ProjectsRepository.listMembers`, a REST-only call.
class MinuteFormScreen extends StatefulWidget {
  const MinuteFormScreen({super.key, required this.project});

  final Project project;

  @override
  State<MinuteFormScreen> createState() => _MinuteFormScreenState();
}

class _MinuteFormScreenState extends State<MinuteFormScreen> {
  final _topicController = TextEditingController();
  final _points = [_PointRow()];
  final _selectedUserIds = <String>{};

  @override
  void initState() {
    super.initState();
    getIt<MinuteFormCubit>().reset();
    unawaited(
      getIt<MinuteParticipantPickerCubit>().load(widget.project.serverId!),
    );
  }

  @override
  void dispose() {
    _topicController.dispose();
    for (final point in _points) {
      point.dispose();
    }
    super.dispose();
  }

  void _addPoint() => setState(() => _points.add(_PointRow()));

  void _removePoint(int index) => setState(() {
        _points.removeAt(index).dispose();
      });

  void _submit(List<ProjectMember> members) {
    final points = [
      for (final point in _points)
        if (point.pointController.text.trim().isNotEmpty)
          MinutePointInput(
            point: point.pointController.text.trim(),
            conclusion: point.conclusionController.text.trim().isEmpty
                ? null
                : point.conclusionController.text.trim(),
          ),
    ];
    final participants = [
      for (final member in members)
        if (_selectedUserIds.contains(member.userId))
          MinuteParticipantInput(
            userId: member.userId,
            organizationId: member.organizationId,
            userEmail: member.email,
            userName: member.name,
          ),
    ];

    unawaited(
      getIt<MinuteFormCubit>().createMinute(
        projectId: widget.project.id,
        topic: _topicController.text.trim(),
        points: points,
        participants: participants,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.minuteCreateTitle)),
      body: BlocConsumer<MinuteFormCubit, MinuteFormState>(
        bloc: getIt<MinuteFormCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () => Navigator.of(context).pop(),
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, formState) {
          final isSubmitting = formState is MinuteFormSubmitting;

          return BlocBuilder<MinuteParticipantPickerCubit,
              MinuteParticipantPickerState>(
            bloc: getIt<MinuteParticipantPickerCubit>(),
            builder: (context, pickerState) {
              final members = pickerState.whenOrNull(
                loaded: (members) => members,
              );

              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  TextField(
                    controller: _topicController,
                    decoration: InputDecoration(
                      labelText: context.l10n.minuteTopicLabel,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    context.l10n.minutePointsLabel,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  for (var i = 0; i < _points.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                TextField(
                                  controller: _points[i].pointController,
                                  decoration: InputDecoration(
                                    labelText: context.l10n.minutePointLabel,
                                  ),
                                ),
                                TextField(
                                  controller: _points[i].conclusionController,
                                  decoration: InputDecoration(
                                    labelText:
                                        context.l10n.minuteConclusionLabel,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: _points.length > 1
                                ? () => _removePoint(i)
                                : null,
                          ),
                        ],
                      ),
                    ),
                  TextButton.icon(
                    onPressed: _addPoint,
                    icon: const Icon(Icons.add),
                    label: Text(context.l10n.minuteAddPoint),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    context.l10n.minuteParticipantsLabel,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (members == null)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else
                    for (final member in members)
                      CheckboxListTile(
                        title: Text(member.name),
                        subtitle: Text(member.email),
                        value: _selectedUserIds.contains(member.userId),
                        onChanged: (checked) => setState(() {
                          if (checked ?? false) {
                            _selectedUserIds.add(member.userId);
                          } else {
                            _selectedUserIds.remove(member.userId);
                          }
                        }),
                      ),
                  const SizedBox(height: 24),
                  AppPrimaryButton(
                    label: context.l10n.minuteSaveButton,
                    isLoading: isSubmitting,
                    onPressed: members == null ? null : () => _submit(members),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
