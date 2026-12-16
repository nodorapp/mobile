import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_progress_snapshot.freezed.dart';

/// A manually-logged "this project is at N% today" reading — the
/// ground-truth progress signal `project_progress_snapshots` already
/// models server-side (`api/internal/projects/domain.go`'s
/// `ProgressSnapshot`), unused by this client until now.
@freezed
abstract class ProjectProgressSnapshot with _$ProjectProgressSnapshot {
  const factory ProjectProgressSnapshot({
    required String id,
    required String projectId,
    required DateTime recordedOn,
    required int percent,
    String? serverId,
  }) = _ProjectProgressSnapshot;
}
