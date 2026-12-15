// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Minute {
  String get id;
  String get projectId;
  String get topic;
  int get version;
  bool get isCurrent;
  bool get isFinished;
  DateTime get createdAt;
  String? get serverId;

  /// Create a copy of Minute
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteCopyWith<Minute> get copyWith =>
      _$MinuteCopyWithImpl<Minute>(this as Minute, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Minute &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.topic, topic) || other.topic == topic) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, projectId, topic, version,
      isCurrent, isFinished, createdAt, serverId);

  @override
  String toString() {
    return 'Minute(id: $id, projectId: $projectId, topic: $topic, version: $version, isCurrent: $isCurrent, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId)';
  }
}

/// @nodoc
abstract mixin class $MinuteCopyWith<$Res> {
  factory $MinuteCopyWith(Minute value, $Res Function(Minute) _then) =
      _$MinuteCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String topic,
      int version,
      bool isCurrent,
      bool isFinished,
      DateTime createdAt,
      String? serverId});
}

/// @nodoc
class _$MinuteCopyWithImpl<$Res> implements $MinuteCopyWith<$Res> {
  _$MinuteCopyWithImpl(this._self, this._then);

  final Minute _self;
  final $Res Function(Minute) _then;

  /// Create a copy of Minute
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? topic = null,
    Object? version = null,
    Object? isCurrent = null,
    Object? isFinished = null,
    Object? createdAt = null,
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
      topic: null == topic
          ? _self.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _self.version
          : version // ignore: cast_nullable_to_non_nullable
              as int,
      isCurrent: null == isCurrent
          ? _self.isCurrent
          : isCurrent // ignore: cast_nullable_to_non_nullable
              as bool,
      isFinished: null == isFinished
          ? _self.isFinished
          : isFinished // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Minute].
extension MinutePatterns on Minute {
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
    TResult Function(_Minute value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Minute() when $default != null:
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
    TResult Function(_Minute value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Minute():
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
    TResult? Function(_Minute value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Minute() when $default != null:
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
            String topic,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Minute() when $default != null:
        return $default(_that.id, _that.projectId, _that.topic, _that.version,
            _that.isCurrent, _that.isFinished, _that.createdAt, _that.serverId);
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
            String topic,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Minute():
        return $default(_that.id, _that.projectId, _that.topic, _that.version,
            _that.isCurrent, _that.isFinished, _that.createdAt, _that.serverId);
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
            String topic,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Minute() when $default != null:
        return $default(_that.id, _that.projectId, _that.topic, _that.version,
            _that.isCurrent, _that.isFinished, _that.createdAt, _that.serverId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Minute implements Minute {
  const _Minute(
      {required this.id,
      required this.projectId,
      required this.topic,
      required this.version,
      required this.isCurrent,
      required this.isFinished,
      required this.createdAt,
      this.serverId});

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String topic;
  @override
  final int version;
  @override
  final bool isCurrent;
  @override
  final bool isFinished;
  @override
  final DateTime createdAt;
  @override
  final String? serverId;

  /// Create a copy of Minute
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MinuteCopyWith<_Minute> get copyWith =>
      __$MinuteCopyWithImpl<_Minute>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Minute &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.topic, topic) || other.topic == topic) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, projectId, topic, version,
      isCurrent, isFinished, createdAt, serverId);

  @override
  String toString() {
    return 'Minute(id: $id, projectId: $projectId, topic: $topic, version: $version, isCurrent: $isCurrent, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId)';
  }
}

/// @nodoc
abstract mixin class _$MinuteCopyWith<$Res> implements $MinuteCopyWith<$Res> {
  factory _$MinuteCopyWith(_Minute value, $Res Function(_Minute) _then) =
      __$MinuteCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String topic,
      int version,
      bool isCurrent,
      bool isFinished,
      DateTime createdAt,
      String? serverId});
}

/// @nodoc
class __$MinuteCopyWithImpl<$Res> implements _$MinuteCopyWith<$Res> {
  __$MinuteCopyWithImpl(this._self, this._then);

  final _Minute _self;
  final $Res Function(_Minute) _then;

  /// Create a copy of Minute
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? topic = null,
    Object? version = null,
    Object? isCurrent = null,
    Object? isFinished = null,
    Object? createdAt = null,
    Object? serverId = freezed,
  }) {
    return _then(_Minute(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      topic: null == topic
          ? _self.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _self.version
          : version // ignore: cast_nullable_to_non_nullable
              as int,
      isCurrent: null == isCurrent
          ? _self.isCurrent
          : isCurrent // ignore: cast_nullable_to_non_nullable
              as bool,
      isFinished: null == isFinished
          ? _self.isFinished
          : isFinished // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
