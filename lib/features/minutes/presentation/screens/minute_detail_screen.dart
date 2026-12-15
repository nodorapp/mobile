import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/minutes/domain/domain.dart';
import 'package:nodorap/features/minutes/presentation/cubit/cubit.dart';

/// Signing/finishing both require [Minute.serverId]. A minute with no
/// local points or participants but a [Minute.serverId] was pulled from
/// another device — this app has no way to fetch its content locally
/// (see [MinutesRepository]'s doc) — so this screen says exactly that
/// instead of showing a bare empty list.
class MinuteDetailScreen extends StatefulWidget {
  const MinuteDetailScreen({super.key, required this.minute});

  final Minute minute;

  @override
  State<MinuteDetailScreen> createState() => _MinuteDetailScreenState();
}

class _MinuteDetailScreenState extends State<MinuteDetailScreen> {
  @override
  void initState() {
    super.initState();
    getIt<MinuteDetailCubit>().watch(widget.minute.id);
  }

  Future<void> _sign(BuildContext context) async {
    final failure = await getIt<MinuteDetailCubit>().sign(widget.minute);
    if (failure != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      );
    }
  }

  Future<void> _confirmFinish(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.minuteFinishConfirmTitle),
        content: Text(context.l10n.minuteFinishConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.minuteFinishCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.minuteFinishConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final failure = await getIt<MinuteDetailCubit>().finish(widget.minute);
    if (!context.mounted) return;
    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message)),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSynced = widget.minute.serverId != null;
    final canAct = isSynced && !widget.minute.isFinished;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.minute.topic),
        actions: canAct
            ? [
                TextButton(
                  onPressed: () => _sign(context),
                  child: Text(
                    context.l10n.minuteSignButton,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () => _confirmFinish(context),
                  child: Text(
                    context.l10n.minuteFinishConfirm,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ]
            : null,
      ),
      body: !isSynced
          ? Center(child: Text(context.l10n.minutePendingSync))
          : BlocBuilder<MinuteDetailCubit, MinuteDetailState>(
              bloc: getIt<MinuteDetailCubit>(),
              builder: (context, state) {
                final loaded = state.whenOrNull(
                  loaded: (points, participants) => (points, participants),
                );
                final points = loaded?.$1 ?? const [];
                final participants = loaded?.$2 ?? const [];

                if (points.isEmpty && participants.isEmpty) {
                  return Center(
                    child: Text(context.l10n.minuteNoLocalDetail),
                  );
                }

                return ListView(
                  children: [
                    if (widget.minute.isFinished)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(context.l10n.minuteFinishedBadge),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        context.l10n.minutePointsLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    for (final point in points)
                      ListTile(
                        title: Text(point.point),
                        subtitle: point.conclusion?.isNotEmpty == true
                            ? Text(point.conclusion!)
                            : null,
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        context.l10n.minuteParticipantsLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    for (final participant in participants)
                      ListTile(
                        title: Text(
                          participant.userName?.isNotEmpty == true
                              ? participant.userName!
                              : participant.userId,
                        ),
                        subtitle: participant.userEmail != null
                            ? Text(participant.userEmail!)
                            : null,
                        trailing: Icon(
                          participant.signed
                              ? Icons.check_circle_outline
                              : Icons.radio_button_unchecked,
                        ),
                      ),
                  ],
                );
              },
            ),
    );
  }
}
