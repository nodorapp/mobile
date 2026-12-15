// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Checklist {
  String get id;
  String get projectId;
  String get checklistTemplateId;
  int get version;
  bool get isCurrent;
  bool get isFinished;
  DateTime get createdAt;
  String? get serverId;
  String? get location;

  /// Create a copy of Checklist
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistCopyWith<Checklist> get copyWith =>
      _$ChecklistCopyWithImpl<Checklist>(this as Checklist, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Checklist &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.checklistTemplateId, checklistTemplateId) ||
                other.checklistTemplateId == checklistTemplateId) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      checklistTemplateId,
      version,
      isCurrent,
      isFinished,
      createdAt,
      serverId,
      location);

  @override
  String toString() {
    return 'Checklist(id: $id, projectId: $projectId, checklistTemplateId: $checklistTemplateId, version: $version, isCurrent: $isCurrent, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId, location: $location)';
  }
}

/// @nodoc
abstract mixin class $ChecklistCopyWith<$Res> {
  factory $ChecklistCopyWith(Checklist value, $Res Function(Checklist) _then) =
      _$ChecklistCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String checklistTemplateId,
      int version,
      bool isCurrent,
      bool isFinished,
      DateTime createdAt,
      String? serverId,
      String? location});
}

/// @nodoc
class _$ChecklistCopyWithImpl<$Res> implements $ChecklistCopyWith<$Res> {
  _$ChecklistCopyWithImpl(this._self, this._then);

  final Checklist _self;
  final $Res Function(Checklist) _then;

  /// Create a copy of Checklist
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? checklistTemplateId = null,
    Object? version = null,
    Object? isCurrent = null,
    Object? isFinished = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? location = freezed,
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
      checklistTemplateId: null == checklistTemplateId
          ? _self.checklistTemplateId
          : checklistTemplateId // ignore: cast_nullable_to_non_nullable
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
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Checklist].
extension ChecklistPatterns on Checklist {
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
    TResult Function(_Checklist value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Checklist() when $default != null:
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
    TResult Function(_Checklist value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Checklist():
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
    TResult? Function(_Checklist value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Checklist() when $default != null:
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
            String checklistTemplateId,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? location)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Checklist() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.checklistTemplateId,
            _that.version,
            _that.isCurrent,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.location);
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
            String checklistTemplateId,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? location)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Checklist():
        return $default(
            _that.id,
            _that.projectId,
            _that.checklistTemplateId,
            _that.version,
            _that.isCurrent,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.location);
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
            String checklistTemplateId,
            int version,
            bool isCurrent,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? location)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Checklist() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.checklistTemplateId,
            _that.version,
            _that.isCurrent,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.location);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Checklist implements Checklist {
  const _Checklist(
      {required this.id,
      required this.projectId,
      required this.checklistTemplateId,
      required this.version,
      required this.isCurrent,
      required this.isFinished,
      required this.createdAt,
      this.serverId,
      this.location});

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String checklistTemplateId;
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
  @override
  final String? location;

  /// Create a copy of Checklist
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChecklistCopyWith<_Checklist> get copyWith =>
      __$ChecklistCopyWithImpl<_Checklist>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Checklist &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.checklistTemplateId, checklistTemplateId) ||
                other.checklistTemplateId == checklistTemplateId) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      checklistTemplateId,
      version,
      isCurrent,
      isFinished,
      createdAt,
      serverId,
      location);

  @override
  String toString() {
    return 'Checklist(id: $id, projectId: $projectId, checklistTemplateId: $checklistTemplateId, version: $version, isCurrent: $isCurrent, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId, location: $location)';
  }
}

/// @nodoc
abstract mixin class _$ChecklistCopyWith<$Res>
    implements $ChecklistCopyWith<$Res> {
  factory _$ChecklistCopyWith(
          _Checklist value, $Res Function(_Checklist) _then) =
      __$ChecklistCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String checklistTemplateId,
      int version,
      bool isCurrent,
      bool isFinished,
      DateTime createdAt,
      String? serverId,
      String? location});
}

/// @nodoc
class __$ChecklistCopyWithImpl<$Res> implements _$ChecklistCopyWith<$Res> {
  __$ChecklistCopyWithImpl(this._self, this._then);

  final _Checklist _self;
  final $Res Function(_Checklist) _then;

  /// Create a copy of Checklist
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? checklistTemplateId = null,
    Object? version = null,
    Object? isCurrent = null,
    Object? isFinished = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? location = freezed,
  }) {
    return _then(_Checklist(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      checklistTemplateId: null == checklistTemplateId
          ? _self.checklistTemplateId
          : checklistTemplateId // ignore: cast_nullable_to_non_nullable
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
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
