import 'dart:async';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Bundles [ProjectFormScreen]'s two constructor arguments into one
/// object, since go_router's `extra` only carries a single value.
class ProjectFormArgs {
  const ProjectFormArgs({required this.organizationId, this.project});

  final String organizationId;
  final Project? project;
}

/// Create when [project] is null, edit otherwise. Editing is REST-only
/// (`ProjectsRepository.updateProject`), so this screen is only ever
/// reachable for a project that already has a [Project.serverId].
class ProjectFormScreen extends StatefulWidget {
  const ProjectFormScreen({
    super.key,
    required this.organizationId,
    this.project,
  });

  final String organizationId;
  final Project? project;

  @override
  State<ProjectFormScreen> createState() => _ProjectFormScreenState();
}

class _ProjectFormScreenState extends State<ProjectFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController =
      TextEditingController(text: widget.project?.name ?? '');

  @override
  void initState() {
    super.initState();
    getIt<ProjectFormCubit>().reset();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final project = widget.project;
    if (project == null) {
      unawaited(
        getIt<ProjectFormCubit>().createProject(
          organizationId: widget.organizationId,
          name: _nameController.text.trim(),
        ),
      );
    } else {
      unawaited(
        getIt<ProjectFormCubit>().updateProject(
          project: project,
          name: _nameController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.project != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? context.l10n.projectEditTitle
              : context.l10n.projectCreateTitle,
        ),
      ),
      body: BlocConsumer<ProjectFormCubit, ProjectFormState>(
        bloc: getIt<ProjectFormCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () => Navigator.of(context).pop(),
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, state) {
          final isSubmitting = state is ProjectFormSubmitting;

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: context.l10n.projectNameLabel,
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? context.l10n.projectNameRequired
                            : null,
                  ),
                  const SizedBox(height: 24),
                  AppPrimaryButton(
                    label: context.l10n.projectSaveButton,
                    isLoading: isSubmitting,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
