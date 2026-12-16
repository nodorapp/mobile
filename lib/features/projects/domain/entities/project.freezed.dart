// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Project {
  String get id;
  String get organizationId;
  String get name;
  bool get isFinished;
  DateTime get createdAt;
  String?
      get serverId; // Never edited by this client's own UI yet — round-tripped verbatim
// on update so a project's address (possibly set by another client)
// isn't silently wiped by `PATCH /projects/{id}`, which replaces the
// whole record rather than merging it.
  String? get addressJson;
  double? get investmentAmount;
  double? get surfaceArea;
  double? get latitude;
  double?
      get longitude; // Set only by a "project_location_confirm" mutation, and only ever
// filled in locally once the pull reconciles the server's own
// timestamp/attribution back — never set by this client directly.
  DateTime? get locationRecordedAt;
  String? get locationRecordedBy;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectCopyWith<Project> get copyWith =>
      _$ProjectCopyWithImpl<Project>(this as Project, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Project &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.addressJson, addressJson) ||
                other.addressJson == addressJson) &&
            (identical(other.investmentAmount, investmentAmount) ||
                other.investmentAmount == investmentAmount) &&
            (identical(other.surfaceArea, surfaceArea) ||
                other.surfaceArea == surfaceArea) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.locationRecordedAt, locationRecordedAt) ||
                other.locationRecordedAt == locationRecordedAt) &&
            (identical(other.locationRecordedBy, locationRecordedBy) ||
                other.locationRecordedBy == locationRecordedBy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      organizationId,
      name,
      isFinished,
      createdAt,
      serverId,
      addressJson,
      investmentAmount,
      surfaceArea,
      latitude,
      longitude,
      locationRecordedAt,
      locationRecordedBy);

  @override
  String toString() {
    return 'Project(id: $id, organizationId: $organizationId, name: $name, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId, addressJson: $addressJson, investmentAmount: $investmentAmount, surfaceArea: $surfaceArea, latitude: $latitude, longitude: $longitude, locationRecordedAt: $locationRecordedAt, locationRecordedBy: $locationRecordedBy)';
  }
}

/// @nodoc
abstract mixin class $ProjectCopyWith<$Res> {
  factory $ProjectCopyWith(Project value, $Res Function(Project) _then) =
      _$ProjectCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String organizationId,
      String name,
      bool isFinished,
      DateTime createdAt,
      String? serverId,
      String? addressJson,
      double? investmentAmount,
      double? surfaceArea,
      double? latitude,
      double? longitude,
      DateTime? locationRecordedAt,
      String? locationRecordedBy});
}

/// @nodoc
class _$ProjectCopyWithImpl<$Res> implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._self, this._then);

  final Project _self;
  final $Res Function(Project) _then;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? organizationId = null,
    Object? name = null,
    Object? isFinished = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? addressJson = freezed,
    Object? investmentAmount = freezed,
    Object? surfaceArea = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? locationRecordedAt = freezed,
    Object? locationRecordedBy = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
      addressJson: freezed == addressJson
          ? _self.addressJson
          : addressJson // ignore: cast_nullable_to_non_nullable
              as String?,
      investmentAmount: freezed == investmentAmount
          ? _self.investmentAmount
          : investmentAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      surfaceArea: freezed == surfaceArea
          ? _self.surfaceArea
          : surfaceArea // ignore: cast_nullable_to_non_nullable
              as double?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      locationRecordedAt: freezed == locationRecordedAt
          ? _self.locationRecordedAt
          : locationRecordedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      locationRecordedBy: freezed == locationRecordedBy
          ? _self.locationRecordedBy
          : locationRecordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Project].
extension ProjectPatterns on Project {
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
    TResult Function(_Project value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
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
    TResult Function(_Project value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project():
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
    TResult? Function(_Project value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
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
            String organizationId,
            String name,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? addressJson,
            double? investmentAmount,
            double? surfaceArea,
            double? latitude,
            double? longitude,
            DateTime? locationRecordedAt,
            String? locationRecordedBy)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
        return $default(
            _that.id,
            _that.organizationId,
            _that.name,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.addressJson,
            _that.investmentAmount,
            _that.surfaceArea,
            _that.latitude,
            _that.longitude,
            _that.locationRecordedAt,
            _that.locationRecordedBy);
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
            String organizationId,
            String name,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? addressJson,
            double? investmentAmount,
            double? surfaceArea,
            double? latitude,
            double? longitude,
            DateTime? locationRecordedAt,
            String? locationRecordedBy)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project():
        return $default(
            _that.id,
            _that.organizationId,
            _that.name,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.addressJson,
            _that.investmentAmount,
            _that.surfaceArea,
            _that.latitude,
            _that.longitude,
            _that.locationRecordedAt,
            _that.locationRecordedBy);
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
            String organizationId,
            String name,
            bool isFinished,
            DateTime createdAt,
            String? serverId,
            String? addressJson,
            double? investmentAmount,
            double? surfaceArea,
            double? latitude,
            double? longitude,
            DateTime? locationRecordedAt,
            String? locationRecordedBy)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Project() when $default != null:
        return $default(
            _that.id,
            _that.organizationId,
            _that.name,
            _that.isFinished,
            _that.createdAt,
            _that.serverId,
            _that.addressJson,
            _that.investmentAmount,
            _that.surfaceArea,
            _that.latitude,
            _that.longitude,
            _that.locationRecordedAt,
            _that.locationRecordedBy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Project implements Project {
  const _Project(
      {required this.id,
      required this.organizationId,
      required this.name,
      required this.isFinished,
      required this.createdAt,
      this.serverId,
      this.addressJson,
      this.investmentAmount,
      this.surfaceArea,
      this.latitude,
      this.longitude,
      this.locationRecordedAt,
      this.locationRecordedBy});

  @override
  final String id;
  @override
  final String organizationId;
  @override
  final String name;
  @override
  final bool isFinished;
  @override
  final DateTime createdAt;
  @override
  final String? serverId;
// Never edited by this client's own UI yet — round-tripped verbatim
// on update so a project's address (possibly set by another client)
// isn't silently wiped by `PATCH /projects/{id}`, which replaces the
// whole record rather than merging it.
  @override
  final String? addressJson;
  @override
  final double? investmentAmount;
  @override
  final double? surfaceArea;
  @override
  final double? latitude;
  @override
  final double? longitude;
// Set only by a "project_location_confirm" mutation, and only ever
// filled in locally once the pull reconciles the server's own
// timestamp/attribution back — never set by this client directly.
  @override
  final DateTime? locationRecordedAt;
  @override
  final String? locationRecordedBy;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectCopyWith<_Project> get copyWith =>
      __$ProjectCopyWithImpl<_Project>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Project &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.addressJson, addressJson) ||
                other.addressJson == addressJson) &&
            (identical(other.investmentAmount, investmentAmount) ||
                other.investmentAmount == investmentAmount) &&
            (identical(other.surfaceArea, surfaceArea) ||
                other.surfaceArea == surfaceArea) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.locationRecordedAt, locationRecordedAt) ||
                other.locationRecordedAt == locationRecordedAt) &&
            (identical(other.locationRecordedBy, locationRecordedBy) ||
                other.locationRecordedBy == locationRecordedBy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      organizationId,
      name,
      isFinished,
      createdAt,
      serverId,
      addressJson,
      investmentAmount,
      surfaceArea,
      latitude,
      longitude,
      locationRecordedAt,
      locationRecordedBy);

  @override
  String toString() {
    return 'Project(id: $id, organizationId: $organizationId, name: $name, isFinished: $isFinished, createdAt: $createdAt, serverId: $serverId, addressJson: $addressJson, investmentAmount: $investmentAmount, surfaceArea: $surfaceArea, latitude: $latitude, longitude: $longitude, locationRecordedAt: $locationRecordedAt, locationRecordedBy: $locationRecordedBy)';
  }
}

/// @nodoc
abstract mixin class _$ProjectCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$ProjectCopyWith(_Project value, $Res Function(_Project) _then) =
      __$ProjectCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String organizationId,
      String name,
      bool isFinished,
      DateTime createdAt,
      String? serverId,
      String? addressJson,
      double? investmentAmount,
      double? surfaceArea,
      double? latitude,
      double? longitude,
      DateTime? locationRecordedAt,
      String? locationRecordedBy});
}

/// @nodoc
class __$ProjectCopyWithImpl<$Res> implements _$ProjectCopyWith<$Res> {
  __$ProjectCopyWithImpl(this._self, this._then);

  final _Project _self;
  final $Res Function(_Project) _then;

  /// Create a copy of Project
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? organizationId = null,
    Object? name = null,
    Object? isFinished = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? addressJson = freezed,
    Object? investmentAmount = freezed,
    Object? surfaceArea = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? locationRecordedAt = freezed,
    Object? locationRecordedBy = freezed,
  }) {
    return _then(_Project(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
      addressJson: freezed == addressJson
          ? _self.addressJson
          : addressJson // ignore: cast_nullable_to_non_nullable
              as String?,
      investmentAmount: freezed == investmentAmount
          ? _self.investmentAmount
          : investmentAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      surfaceArea: freezed == surfaceArea
          ? _self.surfaceArea
          : surfaceArea // ignore: cast_nullable_to_non_nullable
              as double?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      locationRecordedAt: freezed == locationRecordedAt
          ? _self.locationRecordedAt
          : locationRecordedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      locationRecordedBy: freezed == locationRecordedBy
          ? _self.locationRecordedBy
          : locationRecordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
