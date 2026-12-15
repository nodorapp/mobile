import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/presentation/cubit/cubit.dart';

/// Lists an organization's support tickets. Entirely REST-only (see
/// `Ticket`'s doc) — there's no offline create/list here the way every
/// other Fase 5 feature has.
class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key, required this.organizationId});

  final String organizationId;

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(getIt<TicketsListCubit>().load(widget.organizationId));
  }

  Future<void> _createTicket(BuildContext context) async {
    final titleController = TextEditingController();
    getIt<TicketFormCubit>().reset();

    final created = await showDialog<bool>(
      context: context,
      builder: (dialogContext) =>
          BlocConsumer<TicketFormCubit, TicketFormState>(
        bloc: getIt<TicketFormCubit>(),
        listener: (dialogContext, state) {
          state.whenOrNull(
            success: (_) => Navigator.of(dialogContext).pop(true),
            failure: (failure) => ScaffoldMessenger.of(dialogContext)
                .showSnackBar(SnackBar(content: Text(failure.message))),
          );
        },
        builder: (dialogContext, state) {
          final isSubmitting = state is TicketFormSubmitting;
          return AlertDialog(
            title: Text(context.l10n.ticketCreateTitle),
            content: TextField(
              controller: titleController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: context.l10n.ticketTitleLabel,
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSubmitting
                    ? null
                    : () => Navigator.of(dialogContext).pop(false),
                child: Text(context.l10n.ticketCreateCancel),
              ),
              TextButton(
                onPressed: isSubmitting
                    ? null
                    : () => getIt<TicketFormCubit>().createTicket(
                          organizationId: widget.organizationId,
                          title: titleController.text.trim(),
                        ),
                child: isSubmitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.l10n.ticketCreateConfirm),
              ),
            ],
          );
        },
      ),
    );
    titleController.dispose();

    if (created == true && context.mounted) {
      unawaited(getIt<TicketsListCubit>().load(widget.organizationId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.ticketsTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createTicket(context),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<TicketsListCubit, TicketsListState>(
        bloc: getIt<TicketsListCubit>(),
        builder: (context, state) {
          final tickets = state.whenOrNull(loaded: (tickets) => tickets);
          final failure = state.whenOrNull(failure: (failure) => failure);

          if (failure != null) {
            return Center(child: Text(failure.message));
          }
          if (tickets == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (tickets.isEmpty) {
            return Center(child: Text(context.l10n.ticketsEmpty));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppGroupedCard(
                children: [
                  for (final ticket in tickets)
                    ListTile(
                      title: Text(ticket.title),
                      trailing: ticket.isClosed
                          ? Text(
                              context.l10n.ticketClosedBadge,
                              style: TextStyle(color: context.successColor),
                            )
                          : null,
                      onTap: () =>
                          context.push(AppRoutes.ticketDetail, extra: ticket),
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
