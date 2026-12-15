import 'dart:io';

import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: DocumentsRepository)
class DocumentsRepositoryImpl implements DocumentsRepository {
  DocumentsRepositoryImpl(this._db, this._syncEngine);

  final AppDatabase _db;
  final SyncEngine _syncEngine;
  final _uuid = const Uuid();

  @override
  Stream<List<Document>> watchDocuments(String projectId) {
    return (_db.select(_db.localDocuments)
          ..where((t) => t.projectId.equals(projectId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_toDocument).toList());
  }

  @override
  Future<Result<Empty, AppFailure>> createDocument({
    required String projectId,
    required String title,
    required String category,
    required String pickedFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    final id = _uuid.v4();
    final localFilePath = await _persistPickedFile(id, pickedFilePath);

    await _db.into(_db.localDocuments).insert(
          LocalDocumentsCompanion.insert(
            id: id,
            projectId: projectId,
            title: title,
            category: Value(category),
            mimeType: Value(mimeType),
            sizeBytes: Value(sizeBytes),
            localFilePath: Value(localFilePath),
            createdAt: DateTime.now(),
          ),
        );

    await _syncEngine.enqueue(
      entityType: SyncEntityType.document,
      clientUuid: id,
      payload: {
        'project_id': projectId,
        'title': title,
        'category': category,
        'mime_type': mimeType,
        'size_bytes': sizeBytes,
      },
    );
    return const Result.success(empty);
  }

  /// Copies the picked file out of whatever (possibly OS-cleared) cache
  /// path the file picker handed us, into app-documents storage — this
  /// path must stay valid until [SyncEngine] gets around to uploading
  /// it, which (offline-first) can be much later than this call.
  Future<String> _persistPickedFile(String id, String pickedFilePath) async {
    final dir = await getApplicationDocumentsDirectory();
    final documentsDir = Directory(p.join(dir.path, 'documents'));
    await documentsDir.create(recursive: true);
    final destination = p.join(
      documentsDir.path,
      '$id${p.extension(pickedFilePath)}',
    );
    await File(pickedFilePath).copy(destination);
    return destination;
  }

  Document _toDocument(LocalDocument row) {
    return Document(
      id: row.id,
      serverId: row.serverId,
      projectId: row.projectId,
      title: row.title,
      category: row.category,
      mimeType: row.mimeType,
      sizeBytes: row.sizeBytes,
      localFilePath: row.localFilePath,
      createdAt: row.createdAt,
    );
  }
}
