// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_progress_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectProgressSnapshot {
  String get id;
  String get projectId;
  DateTime get recordedOn;
  int get percent;
  String? get serverId;

  /// Create a copy of ProjectProgressSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectProgressSnapshotCopyWith<ProjectProgressSnapshot> get copyWith =>
      _$ProjectProgressSnapshotCopyWithImpl<ProjectProgressSnapshot>(
          this as ProjectProgressSnapshot, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectProgressSnapshot &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.recordedOn, recordedOn) ||
                other.recordedOn == recordedOn) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, projectId, recordedOn, percent, serverId);

  @override
  String toString() {
    return 'ProjectProgressSnapshot(id: $id, projectId: $projectId, recordedOn: $recordedOn, percent: $percent, serverId: $serverId)';
  }
}

/// @nodoc
abstract mixin class $ProjectProgressSnapshotCopyWith<$Res> {
  factory $ProjectProgressSnapshotCopyWith(ProjectProgressSnapshot value,
          $Res Function(ProjectProgressSnapshot) _then) =
      _$ProjectProgressSnapshotCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String projectId,
      DateTime recordedOn,
      int percent,
      String? serverId});
}

/// @nodoc
class _$ProjectProgressSnapshotCopyWithImpl<$Res>
    implements $ProjectProgressSnapshotCopyWith<$Res> {
  _$ProjectProgressSnapshotCopyWithImpl(this._self, this._then);

  final ProjectProgressSnapshot _self;
  final $Res Function(ProjectProgressSnapshot) _then;

  /// Create a copy of ProjectProgressSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? recordedOn = null,
    Object? percent = null,
    Object? serverId = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      recordedOn: null == recordedOn
          ? _self.recordedOn
          : recordedOn // ignore: cast_nullable_to_non_nullable
              as DateTime,
      percent: null == percent
          ? _self.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProjectProgressSnapshot].
extension ProjectProgressSnapshotPatterns on ProjectProgressSnapshot {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ProjectProgressSnapshot value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ProjectProgressSnapshot value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ProjectProgressSnapshot value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String projectId, DateTime recordedOn,
            int percent, String? serverId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot() when $default != null:
        return $default(_that.id, _that.projectId, _that.recordedOn,
            _that.percent, _that.serverId);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String projectId, DateTime recordedOn,
            int percent, String? serverId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot():
        return $default(_that.id, _that.projectId, _that.recordedOn,
            _that.percent, _that.serverId);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String projectId, DateTime recordedOn,
            int percent, String? serverId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectProgressSnapshot() when $default != null:
        return $default(_that.id, _that.projectId, _that.recordedOn,
            _that.percent, _that.serverId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectProgressSnapshot implements ProjectProgressSnapshot {
  const _ProjectProgressSnapshot(
      {required this.id,
      required this.projectId,
      required this.recordedOn,
      required this.percent,
      this.serverId});

  @override
  final String id;
  @override
  final String projectId;
  @override
  final DateTime recordedOn;
  @override
  final int percent;
  @override
  final String? serverId;

  /// Create a copy of ProjectProgressSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectProgressSnapshotCopyWith<_ProjectProgressSnapshot> get copyWith =>
      __$ProjectProgressSnapshotCopyWithImpl<_ProjectProgressSnapshot>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectProgressSnapshot &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.recordedOn, recordedOn) ||
                other.recordedOn == recordedOn) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, projectId, recordedOn, percent, serverId);

  @override
  String toString() {
    return 'ProjectProgressSnapshot(id: $id, projectId: $projectId, recordedOn: $recordedOn, percent: $percent, serverId: $serverId)';
  }
}

/// @nodoc
abstract mixin class _$ProjectProgressSnapshotCopyWith<$Res>
    implements $ProjectProgressSnapshotCopyWith<$Res> {
  factory _$ProjectProgressSnapshotCopyWith(_ProjectProgressSnapshot value,
          $Res Function(_ProjectProgressSnapshot) _then) =
      __$ProjectProgressSnapshotCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      DateTime recordedOn,
      int percent,
      String? serverId});
}

/// @nodoc
class __$ProjectProgressSnapshotCopyWithImpl<$Res>
    implements _$ProjectProgressSnapshotCopyWith<$Res> {
  __$ProjectProgressSnapshotCopyWithImpl(this._self, this._then);

  final _ProjectProgressSnapshot _self;
  final $Res Function(_ProjectProgressSnapshot) _then;

  /// Create a copy of ProjectProgressSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? recordedOn = null,
    Object? percent = null,
    Object? serverId = freezed,
  }) {
    return _then(_ProjectProgressSnapshot(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      recordedOn: null == recordedOn
          ? _self.recordedOn
          : recordedOn // ignore: cast_nullable_to_non_nullable
              as DateTime,
      percent: null == percent
          ? _self.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
