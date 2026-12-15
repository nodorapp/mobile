import 'package:nodorap/core/core.dart';
import 'package:injectable/injectable.dart';

/// REST-only calls on the observations module (`api/internal/
/// observations/http/handlers.go`) — everything the sync protocol
/// doesn't cover: editing, hiding, and managing an observation's photos.
@lazySingleton
class ObservationsRemoteDatasource with RequestMixin {
  // The backend's PATCH replaces the whole record, not a partial merge
  // (same as projects) — callers must re-send every field they want
  // kept, including ones they didn't change.
  Future<Map<String, dynamic>> updateObservation({
    required String observationServerId,
    required String comment,
    int? classification,
    double? latitude,
    double? longitude,
  }) {
    return patch<Map<String, dynamic>>(
      path: '/observations/$observationServerId',
      body: {
        'comment': comment,
        'classification': classification,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
  }

  Future<void> hideObservation(String observationServerId) {
    return delete<void>(path: '/observations/$observationServerId');
  }

  Future<List<dynamic>> listMedia(String observationServerId) {
    return get<List<dynamic>>(
      path: '/observations/$observationServerId/media',
    );
  }

  Future<Map<String, dynamic>> requestMediaUpload({
    required String observationServerId,
    required String mimeType,
    required int sizeBytes,
  }) {
    return post<Map<String, dynamic>>(
      path: '/observations/$observationServerId/media',
      body: {
        'mime_type': mimeType,
        'size_bytes': sizeBytes,
        'uploaded_from': 'mobile',
      },
    );
  }

  Future<void> confirmMediaUpload(String mediaAssetId) {
    return post<void>(path: '/media/$mediaAssetId/confirm');
  }

  Future<String> downloadUrl(String mediaAssetId) async {
    final data = await get<Map<String, dynamic>>(
      path: '/media/$mediaAssetId/download-url',
    );
    return data['download_url'] as String;
  }
}
