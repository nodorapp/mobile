import 'package:drift/drift.dart';

/// A document's metadata only (ADR-0031 explicitly excludes raw media
/// bytes from sync) — the bytes themselves still go through the
/// existing presigned-upload/confirm flow once connectivity returns,
/// tracked here via [localFilePath] and [mediaAssetId], neither of which
/// has a Postgres column: this row's whole reason to exist offline is to
/// remember where the file sits on this device until it can be
/// uploaded.
class LocalDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get projectId => text()();
  TextColumn get title => text()();
  TextColumn get category => text().withDefault(const Constant('general'))();
  TextColumn get mimeType => text()();
  IntColumn get sizeBytes => integer()();
  // Set once the presigned-upload/confirm flow completes — null until then.
  TextColumn get mediaAssetId => text().nullable()();
  // On-device path to the file pending upload; cleared once uploaded.
  TextColumn get localFilePath => text().nullable()();
  TextColumn get createdBy => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get syncSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
