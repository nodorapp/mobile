import 'dart:io';

import 'package:nodorap/core/core.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// The 2-phase upload a "document" mutation still needs after its push
/// mutation succeeds (ADR-0031: sync only ever creates a document's
/// *metadata* — the bytes go through this existing presigned-upload/
/// confirm flow, never a batched multipart endpoint like the old app
/// used). `PUT uploadUrl` then `POST /documents/{id}/confirm`
/// (`api/internal/observations/http/handlers.go`'s `confirmDocumentUpload`
/// — documents live in the `observations` module backend-side).
abstract class IDocumentUploadService {
  Future<void> uploadAndConfirm({
    required String documentServerId,
    required String uploadUrl,
    required String localFilePath,
    required String mimeType,
  });
}

@LazySingleton(as: IDocumentUploadService)
class DocumentUploadService
    with RequestMixin
    implements IDocumentUploadService {
  @override
  Future<void> uploadAndConfirm({
    required String documentServerId,
    required String uploadUrl,
    required String localFilePath,
    required String mimeType,
  }) async {
    final bytes = await File(localFilePath).readAsBytes();

    // A bare Dio with none of getIt<Dio>()'s interceptors: uploadUrl is
    // an absolute URL to object storage, not our own API — it must never
    // carry our Authorization header, and its signature was computed
    // over exactly this Content-Type (`storage.PresignUpload`), so no
    // other header may ride along either.
    final upload = Dio();
    final response = await upload.put<void>(
      uploadUrl,
      data: bytes,
      options: Options(headers: {'Content-Type': mimeType}),
    );
    if ((response.statusCode ?? 0) ~/ 100 != 2) {
      throw const ServerException(message: 'Upload to storage failed');
    }

    await post<Map<String, dynamic>>(
      path: '/documents/$documentServerId/confirm',
    );
  }
}
