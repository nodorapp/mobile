// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Document {
  String get id;
  String get projectId;
  String get title;
  String get category;
  DateTime get createdAt;
  String? get serverId;
  String? get mimeType;
  int?
      get sizeBytes; // Non-null while the byte upload is still pending (set at creation,
// cleared once SyncEngine finishes the PUT) — the only "is this
// document's file actually in storage yet" signal this app has.
  String? get localFilePath;

  /// Create a copy of Document
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DocumentCopyWith<Document> get copyWith =>
      _$DocumentCopyWithImpl<Document>(this as Document, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Document &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.localFilePath, localFilePath) ||
                other.localFilePath == localFilePath));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, projectId, title, category,
      createdAt, serverId, mimeType, sizeBytes, localFilePath);

  @override
  String toString() {
    return 'Document(id: $id, projectId: $projectId, title: $title, category: $category, createdAt: $createdAt, serverId: $serverId, mimeType: $mimeType, sizeBytes: $sizeBytes, localFilePath: $localFilePath)';
  }
}

/// @nodoc
abstract mixin class $DocumentCopyWith<$Res> {
  factory $DocumentCopyWith(Document value, $Res Function(Document) _then) =
      _$DocumentCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      String category,
      DateTime createdAt,
      String? serverId,
      String? mimeType,
      int? sizeBytes,
      String? localFilePath});
}

/// @nodoc
class _$DocumentCopyWithImpl<$Res> implements $DocumentCopyWith<$Res> {
  _$DocumentCopyWithImpl(this._self, this._then);

  final Document _self;
  final $Res Function(Document) _then;

  /// Create a copy of Document
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? category = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? mimeType = freezed,
    Object? sizeBytes = freezed,
    Object? localFilePath = freezed,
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
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      mimeType: freezed == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String?,
      sizeBytes: freezed == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      localFilePath: freezed == localFilePath
          ? _self.localFilePath
          : localFilePath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Document].
extension DocumentPatterns on Document {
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
    TResult Function(_Document value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Document() when $default != null:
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
    TResult Function(_Document value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Document():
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
    TResult? Function(_Document value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Document() when $default != null:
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
    TResult Function(
            String id,
            String projectId,
            String title,
            String category,
            DateTime createdAt,
            String? serverId,
            String? mimeType,
            int? sizeBytes,
            String? localFilePath)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Document() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.title,
            _that.category,
            _that.createdAt,
            _that.serverId,
            _that.mimeType,
            _that.sizeBytes,
            _that.localFilePath);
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
    TResult Function(
            String id,
            String projectId,
            String title,
            String category,
            DateTime createdAt,
            String? serverId,
            String? mimeType,
            int? sizeBytes,
            String? localFilePath)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Document():
        return $default(
            _that.id,
            _that.projectId,
            _that.title,
            _that.category,
            _that.createdAt,
            _that.serverId,
            _that.mimeType,
            _that.sizeBytes,
            _that.localFilePath);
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
    TResult? Function(
            String id,
            String projectId,
            String title,
            String category,
            DateTime createdAt,
            String? serverId,
            String? mimeType,
            int? sizeBytes,
            String? localFilePath)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Document() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.title,
            _that.category,
            _that.createdAt,
            _that.serverId,
            _that.mimeType,
            _that.sizeBytes,
            _that.localFilePath);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Document implements Document {
  const _Document(
      {required this.id,
      required this.projectId,
      required this.title,
      required this.category,
      required this.createdAt,
      this.serverId,
      this.mimeType,
      this.sizeBytes,
      this.localFilePath});

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String title;
  @override
  final String category;
  @override
  final DateTime createdAt;
  @override
  final String? serverId;
  @override
  final String? mimeType;
  @override
  final int? sizeBytes;
// Non-null while the byte upload is still pending (set at creation,
// cleared once SyncEngine finishes the PUT) — the only "is this
// document's file actually in storage yet" signal this app has.
  @override
  final String? localFilePath;

  /// Create a copy of Document
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DocumentCopyWith<_Document> get copyWith =>
      __$DocumentCopyWithImpl<_Document>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Document &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.localFilePath, localFilePath) ||
                other.localFilePath == localFilePath));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, projectId, title, category,
      createdAt, serverId, mimeType, sizeBytes, localFilePath);

  @override
  String toString() {
    return 'Document(id: $id, projectId: $projectId, title: $title, category: $category, createdAt: $createdAt, serverId: $serverId, mimeType: $mimeType, sizeBytes: $sizeBytes, localFilePath: $localFilePath)';
  }
}

/// @nodoc
abstract mixin class _$DocumentCopyWith<$Res>
    implements $DocumentCopyWith<$Res> {
  factory _$DocumentCopyWith(_Document value, $Res Function(_Document) _then) =
      __$DocumentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String title,
      String category,
      DateTime createdAt,
      String? serverId,
      String? mimeType,
      int? sizeBytes,
      String? localFilePath});
}

/// @nodoc
class __$DocumentCopyWithImpl<$Res> implements _$DocumentCopyWith<$Res> {
  __$DocumentCopyWithImpl(this._self, this._then);

  final _Document _self;
  final $Res Function(_Document) _then;

  /// Create a copy of Document
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? title = null,
    Object? category = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? mimeType = freezed,
    Object? sizeBytes = freezed,
    Object? localFilePath = freezed,
  }) {
    return _then(_Document(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      mimeType: freezed == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String?,
      sizeBytes: freezed == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      localFilePath: freezed == localFilePath
          ? _self.localFilePath
          : localFilePath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
