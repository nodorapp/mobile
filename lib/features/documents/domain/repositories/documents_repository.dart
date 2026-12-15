import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/domain/entities/entities.dart';

/// No update/delete here: the permission catalog (ADR-0025) has only
/// `document.upload`, so the backend itself exposes no edit/hide
/// lifecycle for a document (`api/internal/observations/service.go`'s
/// own doc comment on `Service`) — same documented gap as checklists'
/// missing template pricing flag, not an oversight on this side.
abstract class DocumentsRepository {
  Stream<List<Document>> watchDocuments(String projectId);

  Future<Result<Empty, AppFailure>> createDocument({
    required String projectId,
    required String title,
    required String category,
    required String pickedFilePath,
    required String mimeType,
    required int sizeBytes,
  });
}
