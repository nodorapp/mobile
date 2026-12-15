import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/domain/domain.dart';
import 'package:nodorap/features/tickets/presentation/cubit/cubit.dart';

class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({super.key, required this.ticket});

  final Ticket ticket;

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  final _messageController = TextEditingController();
  bool _isClosed = false;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _isClosed = widget.ticket.isClosed;
    unawaited(getIt<TicketDetailCubit>().load(widget.ticket.id));
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() => _isSending = true);
    final failure = await getIt<TicketDetailCubit>().sendMessage(
      ticketId: widget.ticket.id,
      message: text,
    );
    if (!mounted) return;
    setState(() => _isSending = false);
    if (failure != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message)));
    } else {
      _messageController.clear();
    }
  }

  Future<void> _pickAndAttach(String messageId, ImageSource source) async {
    Navigator.of(context).pop();
    final picked = await ImagePicker().pickImage(source: source);
    if (picked == null) return;

    final sizeBytes = await picked.length();
    final failure = await getIt<TicketDetailCubit>().attachMedia(
      messageId: messageId,
      localFilePath: picked.path,
      mimeType: picked.mimeType ?? 'image/jpeg',
      sizeBytes: sizeBytes,
    );
    if (failure != null && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  Future<void> _showAttachmentSourcePicker(String messageId) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.l10n.ticketTakePhoto),
              onTap: () => _pickAndAttach(messageId, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.l10n.ticketChooseFromGallery),
              onTap: () => _pickAndAttach(messageId, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmClose() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.ticketCloseConfirmTitle),
        content: Text(context.l10n.ticketCloseConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.ticketCloseCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.ticketCloseConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final failure = await getIt<TicketDetailCubit>().closeTicket(
      widget.ticket.id,
    );
    if (!mounted) return;
    if (failure != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message)));
    } else {
      setState(() => _isClosed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ticket.title),
        actions: _isClosed
            ? null
            : [
                TextButton(
                  onPressed: _confirmClose,
                  child: Text(
                    context.l10n.ticketCloseConfirm,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<TicketDetailCubit, TicketDetailState>(
              bloc: getIt<TicketDetailCubit>(),
              builder: (context, state) {
                final loaded =
                    state.whenOrNull(loaded: (messages, attachments) {
                  return (messages, attachments);
                });
                final failure = state.whenOrNull(failure: (f) => f);

                if (failure != null) {
                  return Center(child: Text(failure.message));
                }
                if (loaded == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                final (messages, attachmentsByMessageId) = loaded;
                if (messages.isEmpty) {
                  return Center(child: Text(context.l10n.ticketMessagesEmpty));
                }

                return ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final attachments =
                        attachmentsByMessageId[message.id] ?? const [];
                    return ListTile(
                      title: Text(message.message),
                      subtitle: attachments.isEmpty
                          ? null
                          : Text(
                              context.l10n.ticketAttachmentsCount(
                                attachments.length,
                              ),
                            ),
                      trailing: _isClosed
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.attach_file),
                              onPressed: () =>
                                  _showAttachmentSourcePicker(message.id),
                            ),
                    );
                  },
                );
              },
            ),
          ),
          if (!_isClosed)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: context.l10n.ticketMessageHint,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: _isSending
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send),
                      onPressed: _isSending ? null : _send,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
