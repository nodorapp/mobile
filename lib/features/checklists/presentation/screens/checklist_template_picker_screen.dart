import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/domain/domain.dart';
import 'package:nodorap/features/checklists/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/domain/domain.dart';

/// Picks a template to instantiate a new checklist from, then asks for
/// an optional location before creating it. Requires connectivity (the
/// template pool is never cached locally) — creating the checklist
/// itself, once a template is picked, is offline-first.
class ChecklistTemplatePickerScreen extends StatefulWidget {
  const ChecklistTemplatePickerScreen({super.key, required this.project});

  final Project project;

  @override
  State<ChecklistTemplatePickerScreen> createState() =>
      _ChecklistTemplatePickerScreenState();
}

class _ChecklistTemplatePickerScreenState
    extends State<ChecklistTemplatePickerScreen> {
  @override
  void initState() {
    super.initState();
    getIt<ChecklistFormCubit>().reset();
    unawaited(
      getIt<ChecklistTemplatesCubit>().load(widget.project.organizationId),
    );
  }

  Future<void> _pickLocationAndCreate(
    BuildContext context,
    ChecklistTemplateSummary template,
  ) async {
    final locationController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(template.name),
        content: TextField(
          controller: locationController,
          decoration: InputDecoration(
            labelText: context.l10n.checklistLocationLabel,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.checklistCreateCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.checklistCreateConfirm),
          ),
        ],
      ),
    );
    final location = locationController.text.trim();
    locationController.dispose();
    if (confirmed != true || !context.mounted) return;

    unawaited(
      getIt<ChecklistFormCubit>().createChecklist(
        projectId: widget.project.id,
        checklistTemplateId: template.id,
        location: location.isEmpty ? null : location,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.checklistTemplatePickerTitle)),
      body: BlocConsumer<ChecklistFormCubit, ChecklistFormState>(
        bloc: getIt<ChecklistFormCubit>(),
        listener: (context, state) {
          state.whenOrNull(
            success: () => Navigator.of(context).pop(),
            failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.message)),
            ),
          );
        },
        builder: (context, formState) {
          return BlocBuilder<ChecklistTemplatesCubit, ChecklistTemplatesState>(
            bloc: getIt<ChecklistTemplatesCubit>(),
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: CircularProgressIndicator()),
                loading: () => const Center(child: CircularProgressIndicator()),
                failure: (failure) => Center(child: Text(failure.message)),
                loaded: (templates) => templates.isEmpty
                    ? Center(
                        child: Text(context.l10n.checklistTemplatesEmpty),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          AppGroupedCard(
                            children: [
                              for (final template in templates)
                                ListTile(
                                  title: Text(template.name),
                                  subtitle: template.norm?.isNotEmpty == true
                                      ? Text(template.norm!)
                                      : null,
                                  trailing: template.isMaster
                                      ? const Icon(Icons.public_outlined)
                                      : null,
                                  onTap: () => _pickLocationAndCreate(
                                    context,
                                    template,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
              );
            },
          );
        },
      ),
    );
  }
}
