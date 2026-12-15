import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:meta/meta.dart';
import 'package:nodorap/core/local_database/local_checklists_table.dart';
import 'package:nodorap/core/local_database/local_documents_table.dart';
import 'package:nodorap/core/local_database/local_minutes_table.dart';
import 'package:nodorap/core/local_database/local_observations_table.dart';
import 'package:nodorap/core/local_database/local_projects_table.dart';
import 'package:nodorap/core/local_database/local_sync_mutations_table.dart';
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
    LocalSyncMutations,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @visibleForTesting
  // The generated base class's own parameter is named "e" — a super
  // parameter here would trip matching_super_parameters instead.
  // ignore: use_super_parameters
  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  // Fase 3 shipped schemaVersion 1 with no LocalSyncMutations table yet;
  // Fase 4 (the sync engine) adds it here rather than folding it into
  // version 1, to establish the real migration path from day one instead
  // of rewriting history — the old app's version 10 is deliberately not
  // carried over (plan-mobile-bootstrap.md, Fase 3).
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(localSyncMutations);
          }
        },
      );

  /// Wipes every local row — called on logout (`SyncEngine`), since this
  /// device's next signed-in user must never see the previous user's
  /// offline data.
  Future<void> clearAll() {
    return transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'nodorap.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
