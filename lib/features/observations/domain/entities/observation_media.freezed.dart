// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationMedia {
  String get id;
  String get mimeType;
  int get sizeBytes;
  String get status;
  String? get downloadUrl;

  /// Create a copy of ObservationMedia
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationMediaCopyWith<ObservationMedia> get copyWith =>
      _$ObservationMediaCopyWithImpl<ObservationMedia>(
          this as ObservationMedia, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationMedia &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, mimeType, sizeBytes, status, downloadUrl);

  @override
  String toString() {
    return 'ObservationMedia(id: $id, mimeType: $mimeType, sizeBytes: $sizeBytes, status: $status, downloadUrl: $downloadUrl)';
  }
}

/// @nodoc
abstract mixin class $ObservationMediaCopyWith<$Res> {
  factory $ObservationMediaCopyWith(
          ObservationMedia value, $Res Function(ObservationMedia) _then) =
      _$ObservationMediaCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String mimeType,
      int sizeBytes,
      String status,
      String? downloadUrl});
}

/// @nodoc
class _$ObservationMediaCopyWithImpl<$Res>
    implements $ObservationMediaCopyWith<$Res> {
  _$ObservationMediaCopyWithImpl(this._self, this._then);

  final ObservationMedia _self;
  final $Res Function(ObservationMedia) _then;

  /// Create a copy of ObservationMedia
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mimeType = null,
    Object? sizeBytes = null,
    Object? status = null,
    Object? downloadUrl = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      mimeType: null == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      downloadUrl: freezed == downloadUrl
          ? _self.downloadUrl
          : downloadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ObservationMedia].
extension ObservationMediaPatterns on ObservationMedia {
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
    TResult Function(_ObservationMedia value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia() when $default != null:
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
    TResult Function(_ObservationMedia value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia():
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
    TResult? Function(_ObservationMedia value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia() when $default != null:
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
    TResult Function(String id, String mimeType, int sizeBytes, String status,
            String? downloadUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia() when $default != null:
        return $default(_that.id, _that.mimeType, _that.sizeBytes, _that.status,
            _that.downloadUrl);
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
    TResult Function(String id, String mimeType, int sizeBytes, String status,
            String? downloadUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia():
        return $default(_that.id, _that.mimeType, _that.sizeBytes, _that.status,
            _that.downloadUrl);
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
    TResult? Function(String id, String mimeType, int sizeBytes, String status,
            String? downloadUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ObservationMedia() when $default != null:
        return $default(_that.id, _that.mimeType, _that.sizeBytes, _that.status,
            _that.downloadUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ObservationMedia implements ObservationMedia {
  const _ObservationMedia(
      {required this.id,
      required this.mimeType,
      required this.sizeBytes,
      required this.status,
      this.downloadUrl});

  @override
  final String id;
  @override
  final String mimeType;
  @override
  final int sizeBytes;
  @override
  final String status;
  @override
  final String? downloadUrl;

  /// Create a copy of ObservationMedia
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ObservationMediaCopyWith<_ObservationMedia> get copyWith =>
      __$ObservationMediaCopyWithImpl<_ObservationMedia>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ObservationMedia &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, mimeType, sizeBytes, status, downloadUrl);

  @override
  String toString() {
    return 'ObservationMedia(id: $id, mimeType: $mimeType, sizeBytes: $sizeBytes, status: $status, downloadUrl: $downloadUrl)';
  }
}

/// @nodoc
abstract mixin class _$ObservationMediaCopyWith<$Res>
    implements $ObservationMediaCopyWith<$Res> {
  factory _$ObservationMediaCopyWith(
          _ObservationMedia value, $Res Function(_ObservationMedia) _then) =
      __$ObservationMediaCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String mimeType,
      int sizeBytes,
      String status,
      String? downloadUrl});
}

/// @nodoc
class __$ObservationMediaCopyWithImpl<$Res>
    implements _$ObservationMediaCopyWith<$Res> {
  __$ObservationMediaCopyWithImpl(this._self, this._then);

  final _ObservationMedia _self;
  final $Res Function(_ObservationMedia) _then;

  /// Create a copy of ObservationMedia
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? mimeType = null,
    Object? sizeBytes = null,
    Object? status = null,
    Object? downloadUrl = freezed,
  }) {
    return _then(_ObservationMedia(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      mimeType: null == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      downloadUrl: freezed == downloadUrl
          ? _self.downloadUrl
          : downloadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
