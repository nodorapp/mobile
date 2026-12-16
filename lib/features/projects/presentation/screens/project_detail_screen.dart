import 'dart:async';
import 'dart:convert';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/checklists/presentation/screens/checklists_screen.dart';
import 'package:nodorap/features/minutes/presentation/screens/minutes_screen.dart';
import 'package:nodorap/features/observations/presentation/screens/observation_form_screen.dart';
import 'package:nodorap/features/observations/presentation/screens/observations_screen.dart';
import 'package:nodorap/features/projects/domain/domain.dart';
import 'package:nodorap/features/projects/presentation/cubit/cubit.dart';
import 'package:nodorap/features/projects/presentation/screens/project_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// A project's mini dashboard — a bottom [NavigationBar] gives fast,
/// state-preserving switching between its three core sub-sections
/// (Observations / Checklists / Minutes), the fast-nav gap the dashboard
/// (`HomeScreen`) used to force into a push/pop stack. Documents,
/// members, and edit/delete (all secondary next to those three, and
/// edit/delete/members need [Project.serverId]) live behind the info
/// sheet instead of taking a 4th tab slot.
class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    getIt<ProjectDetailCubit>().reset();
  }

  void _onCreatePressed(BuildContext context) {
    switch (_tabIndex) {
      case 0:
        context.push(
          AppRoutes.observationForm,
          extra: ObservationFormArgs(projectId: widget.project.id),
        );
      case 1:
        context.push(AppRoutes.checklistTemplatePicker, extra: widget.project);
      case 2:
        if (widget.project.serverId == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.minuteProjectNotSynced)),
          );
          return;
        }
        context.push(AppRoutes.minuteForm, extra: widget.project);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProjectDetailCubit, ProjectDetailState>(
      bloc: getIt<ProjectDetailCubit>(),
      listener: (context, state) {
        state.whenOrNull(
          deleted: () => Navigator.of(context).pop(),
          locationConfirmed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.projectLocationConfirmedSnackbar),
            ),
          ),
          progressLogged: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.projectLogProgressSnackbar)),
          ),
          failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(failure.message)),
          ),
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.project.name),
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline),
              tooltip: context.l10n.projectInfoTitle,
              onPressed: () => _showProjectInfo(context),
            ),
          ],
        ),
        body: IndexedStack(
          index: _tabIndex,
          children: [
            ObservationsListView(projectId: widget.project.id),
            ChecklistsListView(project: widget.project),
            MinutesListView(project: widget.project),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _onCreatePressed(context),
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tabIndex,
          onDestinationSelected: (index) => setState(() => _tabIndex = index),
          destinations: [
            NavigationDestination(
              icon: StreamBuilder<int>(
                stream: getIt<ProjectsRepository>()
                    .watchOpenObservationsCount(widget.project.id),
                builder: (context, snapshot) {
                  final count = snapshot.data ?? 0;
                  return Badge(
                    isLabelVisible: count > 0,
                    label: Text('$count'),
                    child: const Icon(Icons.notes_outlined),
                  );
                },
              ),
              label: context.l10n.observationsTitle,
            ),
            NavigationDestination(
              icon: const Icon(Icons.checklist_outlined),
              label: context.l10n.checklistsTitle,
            ),
            NavigationDestination(
              icon: const Icon(Icons.event_note_outlined),
              label: context.l10n.minutesTitle,
            ),
          ],
        ),
      ),
    );
  }

  void _showProjectInfo(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => _ProjectInfoSheet(project: widget.project),
    );
  }
}

class _ProjectInfoSheet extends StatefulWidget {
  const _ProjectInfoSheet({required this.project});

  final Project project;

  @override
  State<_ProjectInfoSheet> createState() => _ProjectInfoSheetState();
}

class _ProjectInfoSheetState extends State<_ProjectInfoSheet> {
  Project get project => widget.project;
  bool _confirmingLocation = false;

  String? _formattedAddress() {
    if (project.addressJson == null) return null;
    try {
      final decoded = jsonDecode(project.addressJson!);
      if (decoded is String && decoded.isNotEmpty) return decoded;
      if (decoded is Map) {
        final parts = decoded.values.whereType<String>().where(
              (v) => v.isNotEmpty,
            );
        if (parts.isNotEmpty) return parts.join(', ');
      }
    } on FormatException {
      // Opaque, server-set JSON (no fixed shape on either side) — if it
      // doesn't decode cleanly, just show nothing rather than guess.
    }
    return null;
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.projectDeleteConfirmTitle),
        content: Text(context.l10n.projectDeleteConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.projectDeleteCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.projectDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    Navigator.of(context).pop();
    unawaited(getIt<ProjectDetailCubit>().deleteProject(project));
  }

  Future<void> _confirmLocation(BuildContext context) async {
    setState(() => _confirmingLocation = true);

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!mounted) return;
      setState(() => _confirmingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.projectLocationServiceDisabled)),
      );
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (!mounted) return;

    if (permission == LocationPermission.deniedForever) {
      setState(() => _confirmingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.projectLocationPermissionDeniedForever),
        ),
      );
      return;
    }
    if (permission == LocationPermission.denied) {
      setState(() => _confirmingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.projectLocationPermissionDenied)),
      );
      return;
    }

    final position = await Geolocator.getCurrentPosition();
    if (!mounted) return;

    Navigator.of(context).pop();
    unawaited(
      getIt<ProjectDetailCubit>().confirmLocation(
        project: project,
        latitude: position.latitude,
        longitude: position.longitude,
      ),
    );
  }

  Future<void> _showLogProgressDialog(BuildContext context) async {
    final controller = TextEditingController();
    final percent = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.projectLogProgressTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: dialogContext.l10n.projectLogProgressPercentLabel,
            suffixText: '%',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(dialogContext.l10n.projectDeleteCancel),
          ),
          TextButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              if (value == null || value < 0 || value > 100) return;
              Navigator.of(dialogContext).pop(value);
            },
            child: Text(dialogContext.l10n.projectSaveButton),
          ),
        ],
      ),
    );
    if (percent == null) return;
    unawaited(
      getIt<ProjectDetailCubit>().logProgress(
        projectId: project.id,
        percent: percent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSynced = project.serverId != null;
    final address = _formattedAddress();
    final currencyFormat =
        NumberFormat.currency(symbol: r'$', decimalDigits: 0);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.projectInfoTitle, style: context.titleLarge),
            const SizedBox(height: 16),
            if (!isSynced)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  context.l10n.projectPendingSync,
                  style: TextStyle(color: context.warningColor),
                ),
              ),
            if (project.isFinished)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(context.l10n.projectFinishedBadge),
              ),
            if (address != null)
              _InfoRow(label: context.l10n.projectAddressLabel, value: address),
            if (project.investmentAmount != null)
              _InfoRow(
                label: context.l10n.projectInvestmentLabel,
                value: currencyFormat.format(project.investmentAmount),
              ),
            if (project.surfaceArea != null)
              _InfoRow(
                label: context.l10n.projectSurfaceAreaLabel,
                value: '${project.surfaceArea!.toStringAsFixed(0)} m²',
              ),
            _InfoRow(
              label: context.l10n.projectLocationLabel,
              value: project.locationRecordedAt != null
                  ? context.l10n.projectLocationConfirmedAt(
                      DateFormat.yMMMd()
                          .add_jm()
                          .format(project.locationRecordedAt!.toLocal()),
                    )
                  : context.l10n.projectLocationNotConfirmed,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: _confirmingLocation
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : TextButton.icon(
                      onPressed: () => _confirmLocation(context),
                      icon: const Icon(Icons.my_location),
                      label: Text(context.l10n.projectConfirmLocationButton),
                    ),
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.trending_up),
              title: Text(context.l10n.projectLogProgressButton),
              onTap: () {
                Navigator.of(context).pop();
                _showLogProgressDialog(context);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.folder_outlined),
              title: Text(context.l10n.documentsTitle),
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.documents, extra: project);
              },
            ),
            if (isSynced) ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.people_outline),
                title: Text(context.l10n.projectMembersTitle),
                onTap: () {
                  Navigator.of(context).pop();
                  context.push(AppRoutes.projectMembers,
                      extra: project.serverId);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.edit_outlined),
                title: Text(context.l10n.projectEditTitle),
                onTap: () {
                  Navigator.of(context).pop();
                  context.push(
                    AppRoutes.projectForm,
                    extra: ProjectFormArgs(
                      organizationId: project.organizationId,
                      project: project,
                    ),
                  );
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.delete_outline, color: context.errorColor),
                title: Text(
                  context.l10n.projectDeleteConfirm,
                  style: TextStyle(color: context.errorColor),
                ),
                onTap: () => _confirmDelete(context),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(label,
                style:
                    context.bodySmall.copyWith(color: context.mutedTextColor)),
          ),
          Expanded(child: Text(value, style: context.bodyMedium)),
        ],
      ),
    );
  }
}
