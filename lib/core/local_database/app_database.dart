import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:meta/meta.dart';
import 'package:nodorap/core/local_database/local_checklists_table.dart';
import 'package:nodorap/core/local_database/local_documents_table.dart';
import 'package:nodorap/core/local_database/local_minutes_table.dart';
import 'package:nodorap/core/local_database/local_observations_table.dart';
import 'package:nodorap/core/local_database/local_projects_table.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// The on-device store for the 5 aggregates ADR-0031 lets a field crew
/// create and edit fully offline: projects, observations, documents
/// (metadata only), checklists (+ items), and minutes (+ points and
/// participants). `schemaVersion` starts at 1 — the old app's version 10
/// is not carried over (plan-mobile-bootstrap.md, Fase 3).
@DriftDatabase(
  tables: [
    LocalProjects,
    LocalObservations,
    LocalDocuments,
    LocalChecklists,
    LocalChecklistItems,
    LocalMinutes,
    LocalMinutePoints,
    LocalMinuteParticipants,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @visibleForTesting
  // The generated base class's own parameter is named "e" — a super
  // parameter here would trip matching_super_parameters instead.
  // ignore: use_super_parameters
  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'nodorap.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
