import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mime/mime.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/domain/domain.dart';
import 'package:nodorap/features/documents/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

class DocumentFormScreen extends StatefulWidget {
  const DocumentFormScreen({super.key, required this.project});

  final Project project;

  @override
  State<DocumentFormScreen> createState() => _DocumentFormScreenState();
}

class _DocumentFormScreenState extends State<DocumentFormScreen> {
  final _titleController = TextEditingController();
  String _category = DocumentCategories.general;
  PlatformFile? _pickedFile;

  @override
  void initState() {
    super.initState();
    getIt<DocumentFormCubit>().reset();
    _titleController.addListener(_onTitleChanged);
  }

  void _onTitleChanged() => setState(() {});

  @override
  void dispose() {
    _titleController.removeListener(_onTitleChanged);
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    final file = result?.files.singleOrNull;
    if (file == null) return;
    setState(() {
      _pickedFile = file;
      if (_titleController.text.isEmpty) {
        _titleController.text = file.name;
      }
    });
  }

  void _submit() {
    final file = _pickedFile;
    if (file?.path == null) return;
    final mimeType = lookupMimeType(file!.path!) ?? 'application/octet-stream';

    unawaited(
      getIt<DocumentFormCubit>().createDocument(
        projectId: widget.project.id,
        title: _titleController.text.trim(),
        category: _category,
        pickedFilePath: file.path!,
        mimeType: mimeType,
        sizeBytes: file.size,
      ),
    );
  }

  String _categoryLabel(BuildContext context, String category) {
    return switch (category) {
      DocumentCategories.legal => context.l10n.documentCategoryLegal,
      DocumentCategories.technical => context.l10n.documentCategoryTechnical,
      DocumentCategories.administrative =>
        context.l10n.documentCategoryAdministrative,
      DocumentCategories.other => context.l10n.documentCategoryOther,
      _ => context.l10n.documentCategoryGeneral,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.documentCreateTitle)),
      body: BlocConsumer<DocumentFormCubit, DocumentFormState>(
        bloc: getIt<DocumentFormCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () => Navigator.of(context).pop(),
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, state) {
          final isSubmitting = state is DocumentFormSubmitting;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: Text(
                  _pickedFile?.name ?? context.l10n.documentPickFile,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: context.l10n.documentTitleLabel,
                ),
              ),
              const SizedBox(height: 24),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: InputDecoration(
                  labelText: context.l10n.documentCategoryLabel,
                ),
                items: [
                  for (final category in DocumentCategories.all)
                    DropdownMenuItem(
                      value: category,
                      child: Text(_categoryLabel(context, category)),
                    ),
                ],
                onChanged: (value) =>
                    setState(() => _category = value ?? _category),
              ),
              const SizedBox(height: 24),
              AppPrimaryButton(
                label: context.l10n.documentSaveButton,
                isLoading: isSubmitting,
                onPressed:
                    _pickedFile == null || _titleController.text.trim().isEmpty
                        ? null
                        : _submit,
              ),
            ],
          );
        },
      ),
    );
  }
}
