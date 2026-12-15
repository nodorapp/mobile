import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';
import 'package:nodorap/features/checklists/presentation/cubit/cubit.dart';

/// Bundles this screen's constructor arguments into one object, since
/// go_router's `extra` only carries a single value — same reasoning as
/// `ObservationFormArgs`. [organizationId] is only needed to route into
/// `BillingScreen` if [ChecklistSyncStatusCubit] reports this checklist
/// failed to sync because its template needs purchasing.
class ChecklistDetailArgs {
  const ChecklistDetailArgs({
    required this.checklist,
    required this.organizationId,
  });

  final Checklist checklist;
  final String organizationId;
}

/// Shows a checklist's items and lets the field crew fill them in.
/// [Checklist.serverId] being null means the checklist's own "create"
/// mutation hasn't synced yet — its items don't exist locally until it
/// does (see [ChecklistItem]'s doc), so this just shows a pending
/// notice, or — if that mutation has since failed — why (see
/// [ChecklistsRepository.watchChecklistSyncFailure]) instead of an
/// empty list.
class ChecklistDetailScreen extends StatefulWidget {
  const ChecklistDetailScreen({super.key, required this.args});

  final ChecklistDetailArgs args;

  Checklist get checklist => args.checklist;

  @override
  State<ChecklistDetailScreen> createState() => _ChecklistDetailScreenState();
}

class _ChecklistDetailScreenState extends State<ChecklistDetailScreen> {
  @override
  void initState() {
    super.initState();
    getIt<ChecklistDetailCubit>().watch(widget.checklist.id);
    if (widget.checklist.serverId == null) {
      getIt<ChecklistSyncStatusCubit>().watch(widget.checklist.id);
    }
  }

  Future<void> _editComment(ChecklistItem item) async {
    final controller = TextEditingController(text: item.comment ?? '');
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.checklistItemCommentDialogTitle),
        content: TextField(controller: controller, maxLines: 3),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.checklistCreateCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.checklistItemCommentSave),
          ),
        ],
      ),
    );
    final comment = controller.text.trim();
    controller.dispose();
    if (confirmed != true || !mounted) return;

    unawaited(
      getIt<ChecklistDetailCubit>().fillItem(
        item: item,
        passes: item.passes,
        comment: comment,
      ),
    );
  }

  Future<void> _confirmFinish(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.checklistFinishConfirmTitle),
        content: Text(context.l10n.checklistFinishConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.checklistFinishCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.checklistFinishConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    unawaited(
      getIt<ChecklistDetailCubit>().finishChecklist(widget.checklist),
    );
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isSynced = widget.checklist.serverId != null;
    final canFinish = isSynced && !widget.checklist.isFinished;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.checklist.location?.isNotEmpty == true
              ? widget.checklist.location!
              : context.l10n.checklistNoLocation,
        ),
        actions: canFinish
            ? [
                TextButton(
                  onPressed: () => _confirmFinish(context),
                  child: Text(
                    context.l10n.checklistFinishConfirm,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ]
            : null,
      ),
      body: !isSynced
          ? BlocBuilder<ChecklistSyncStatusCubit, ChecklistSyncStatusState>(
              bloc: getIt<ChecklistSyncStatusCubit>(),
              builder: (context, syncState) {
                final errorMessage = syncState.whenOrNull(
                  value: (errorMessage) => errorMessage,
                );
                if (errorMessage == null) {
                  return Center(
                    child: Text(context.l10n.checklistPendingSyncItems),
                  );
                }
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          errorMessage,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => context.push(
                          AppRoutes.billing,
                          extra: widget.args.organizationId,
                        ),
                        child: Text(context.l10n.checklistViewPlans),
                      ),
                    ],
                  ),
                );
              },
            )
          : BlocBuilder<ChecklistDetailCubit, ChecklistDetailState>(
              bloc: getIt<ChecklistDetailCubit>(),
              builder: (context, state) {
                final items =
                    state.whenOrNull(loaded: (items) => items) ?? const [];
                if (items.isEmpty) {
                  return Center(
                    child: Text(context.l10n.checklistPendingSyncItems),
                  );
                }

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ListTile(
                      title: Text(item.concept),
                      subtitle: item.comment?.isNotEmpty == true
                          ? Text(item.comment!)
                          : null,
                      trailing: widget.checklist.isFinished
                          ? Icon(
                              item.passes == null
                                  ? Icons.remove
                                  : item.passes!
                                      ? Icons.check_circle_outline
                                      : Icons.cancel_outlined,
                            )
                          : SegmentedButton<bool?>(
                              segments: [
                                ButtonSegment(
                                  value: true,
                                  label: Text(context.l10n.checklistItemPass),
                                ),
                                ButtonSegment(
                                  value: false,
                                  label: Text(context.l10n.checklistItemFail),
                                ),
                              ],
                              selected: {item.passes},
                              emptySelectionAllowed: true,
                              onSelectionChanged: (selection) => unawaited(
                                getIt<ChecklistDetailCubit>().fillItem(
                                  item: item,
                                  passes: selection.isEmpty
                                      ? null
                                      : selection.first,
                                  comment: item.comment ?? '',
                                ),
                              ),
                            ),
                      onTap: widget.checklist.isFinished
                          ? null
                          : () => _editComment(item),
                    );
                  },
                );
              },
            ),
    );
  }
}
