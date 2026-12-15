import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

/// Lists every locally-known document for [project]. There's no detail
/// screen — a document can't be viewed, edited, or hidden from this app
/// (see `DocumentsRepository`'s doc on the backend gap and the missing
/// permission), so each row only ever shows its own metadata and sync
/// status.
class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key, required this.project});

  final Project project;

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  @override
  void initState() {
    super.initState();
    getIt<DocumentsListCubit>().watch(widget.project.id);
  }

  String _statusLabel(BuildContext context, {required bool hasLocalFile}) {
    return hasLocalFile
        ? context.l10n.documentUploadPending
        : context.l10n.documentUploaded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.documentsTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(
          AppRoutes.documentForm,
          extra: widget.project,
        ),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<DocumentsListCubit, DocumentsListState>(
        bloc: getIt<DocumentsListCubit>(),
        builder: (context, state) {
          final documents = state.whenOrNull(loaded: (documents) => documents);
          if (documents == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (documents.isEmpty) {
            return Center(child: Text(context.l10n.documentsEmpty));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppGroupedCard(
                dividerIndent: 56,
                children: [
                  for (final document in documents)
                    ListTile(
                      leading: const Icon(Icons.description_outlined),
                      title: Text(document.title),
                      subtitle: document.serverId == null
                          ? Text(
                              context.l10n.documentPendingSync,
                              style: TextStyle(color: context.warningColor),
                            )
                          : Text(
                              _statusLabel(
                                context,
                                hasLocalFile: document.localFilePath != null,
                              ),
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
