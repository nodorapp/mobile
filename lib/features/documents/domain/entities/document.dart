import 'package:freezed_annotation/freezed_annotation.dart';

part 'document.freezed.dart';

/// Document categories, matching `api/internal/observations/domain.go`'s
/// `Category*` constants (documents live in the `observations` module
/// backend-side).
abstract final class DocumentCategories {
  static const general = 'general';
  static const legal = 'legal';
  static const technical = 'technical';
  static const administrative = 'administrative';
  static const other = 'other';

  static const all = [general, legal, technical, administrative, other];
}

/// Mirrors a `LocalDocuments` row. Creating one is offline-first
/// (ADR-0031): the metadata goes through the usual sync mutation, and
/// [SyncEngine] itself uploads the actual bytes afterward (a 2-phase
/// presigned PUT + confirm, `IDocumentUploadService`) once that
/// mutation's result comes back with an `upload_url`.
///
/// There's no way to view/download a document's file from this app once
/// it's uploaded: `POST /documents/{id}/confirm`'s response never
/// surfaces the media asset id needed for
/// `GET /media/{mediaId}/download-url` (confirmed by reading
/// `api/internal/observations/http/handlers.go`'s `documentResponse` —
/// it only ever has `id/project_id/title/category/upload_url`). This is
/// a real backend gap, not a missing mobile feature — documented instead
/// of built around.
@freezed
abstract class Document with _$Document {
  const factory Document({
    required String id,
    required String projectId,
    required String title,
    required String category,
    required DateTime createdAt,
    String? serverId,
    String? mimeType,
    int? sizeBytes,
    // Non-null while the byte upload is still pending (set at creation,
    // cleared once SyncEngine finishes the PUT) — the only "is this
    // document's file actually in storage yet" signal this app has.
    String? localFilePath,
  }) = _Document;
}
