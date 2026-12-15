import 'package:freezed_annotation/freezed_annotation.dart';

part 'observation_media.freezed.dart';

/// One photo attached to an observation (`media_assets`, `owner_type =
/// 'observation'`). [downloadUrl] is only ever set once [status] is
/// `"available"` — fetched as a separate presigned-GET call per asset
/// right after listing, since the list endpoint itself never returns one.
@freezed
abstract class ObservationMedia with _$ObservationMedia {
  const factory ObservationMedia({
    required String id,
    required String mimeType,
    required int sizeBytes,
    required String status,
    String? downloadUrl,
  }) = _ObservationMedia;
}
