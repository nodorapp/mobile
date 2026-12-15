// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Observation {
  String get id;
  String get projectId;
  String get kind;
  String get status;
  bool get isHidden;
  DateTime get createdAt;
  String? get serverId;
  int? get sequenceNumber;
  String? get comment;
  int? get classification;
  double? get latitude;
  double? get longitude;

  /// Create a copy of Observation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationCopyWith<Observation> get copyWith =>
      _$ObservationCopyWithImpl<Observation>(this as Observation, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Observation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.sequenceNumber, sequenceNumber) ||
                other.sequenceNumber == sequenceNumber) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.classification, classification) ||
                other.classification == classification) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      kind,
      status,
      isHidden,
      createdAt,
      serverId,
      sequenceNumber,
      comment,
      classification,
      latitude,
      longitude);

  @override
  String toString() {
    return 'Observation(id: $id, projectId: $projectId, kind: $kind, status: $status, isHidden: $isHidden, createdAt: $createdAt, serverId: $serverId, sequenceNumber: $sequenceNumber, comment: $comment, classification: $classification, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class $ObservationCopyWith<$Res> {
  factory $ObservationCopyWith(
          Observation value, $Res Function(Observation) _then) =
      _$ObservationCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String projectId,
      String kind,
      String status,
      bool isHidden,
      DateTime createdAt,
      String? serverId,
      int? sequenceNumber,
      String? comment,
      int? classification,
      double? latitude,
      double? longitude});
}

/// @nodoc
class _$ObservationCopyWithImpl<$Res> implements $ObservationCopyWith<$Res> {
  _$ObservationCopyWithImpl(this._self, this._then);

  final Observation _self;
  final $Res Function(Observation) _then;

  /// Create a copy of Observation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? kind = null,
    Object? status = null,
    Object? isHidden = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? sequenceNumber = freezed,
    Object? comment = freezed,
    Object? classification = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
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
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isHidden: null == isHidden
          ? _self.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumber: freezed == sequenceNumber
          ? _self.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      classification: freezed == classification
          ? _self.classification
          : classification // ignore: cast_nullable_to_non_nullable
              as int?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Observation].
extension ObservationPatterns on Observation {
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
    TResult Function(_Observation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Observation() when $default != null:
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
    TResult Function(_Observation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Observation():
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
    TResult? Function(_Observation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Observation() when $default != null:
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
            String kind,
            String status,
            bool isHidden,
            DateTime createdAt,
            String? serverId,
            int? sequenceNumber,
            String? comment,
            int? classification,
            double? latitude,
            double? longitude)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Observation() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.kind,
            _that.status,
            _that.isHidden,
            _that.createdAt,
            _that.serverId,
            _that.sequenceNumber,
            _that.comment,
            _that.classification,
            _that.latitude,
            _that.longitude);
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
            String kind,
            String status,
            bool isHidden,
            DateTime createdAt,
            String? serverId,
            int? sequenceNumber,
            String? comment,
            int? classification,
            double? latitude,
            double? longitude)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Observation():
        return $default(
            _that.id,
            _that.projectId,
            _that.kind,
            _that.status,
            _that.isHidden,
            _that.createdAt,
            _that.serverId,
            _that.sequenceNumber,
            _that.comment,
            _that.classification,
            _that.latitude,
            _that.longitude);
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
            String kind,
            String status,
            bool isHidden,
            DateTime createdAt,
            String? serverId,
            int? sequenceNumber,
            String? comment,
            int? classification,
            double? latitude,
            double? longitude)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Observation() when $default != null:
        return $default(
            _that.id,
            _that.projectId,
            _that.kind,
            _that.status,
            _that.isHidden,
            _that.createdAt,
            _that.serverId,
            _that.sequenceNumber,
            _that.comment,
            _that.classification,
            _that.latitude,
            _that.longitude);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Observation implements Observation {
  const _Observation(
      {required this.id,
      required this.projectId,
      required this.kind,
      required this.status,
      required this.isHidden,
      required this.createdAt,
      this.serverId,
      this.sequenceNumber,
      this.comment,
      this.classification,
      this.latitude,
      this.longitude});

  @override
  final String id;
  @override
  final String projectId;
  @override
  final String kind;
  @override
  final String status;
  @override
  final bool isHidden;
  @override
  final DateTime createdAt;
  @override
  final String? serverId;
  @override
  final int? sequenceNumber;
  @override
  final String? comment;
  @override
  final int? classification;
  @override
  final double? latitude;
  @override
  final double? longitude;

  /// Create a copy of Observation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ObservationCopyWith<_Observation> get copyWith =>
      __$ObservationCopyWithImpl<_Observation>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Observation &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.serverId, serverId) ||
                other.serverId == serverId) &&
            (identical(other.sequenceNumber, sequenceNumber) ||
                other.sequenceNumber == sequenceNumber) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.classification, classification) ||
                other.classification == classification) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      projectId,
      kind,
      status,
      isHidden,
      createdAt,
      serverId,
      sequenceNumber,
      comment,
      classification,
      latitude,
      longitude);

  @override
  String toString() {
    return 'Observation(id: $id, projectId: $projectId, kind: $kind, status: $status, isHidden: $isHidden, createdAt: $createdAt, serverId: $serverId, sequenceNumber: $sequenceNumber, comment: $comment, classification: $classification, latitude: $latitude, longitude: $longitude)';
  }
}

/// @nodoc
abstract mixin class _$ObservationCopyWith<$Res>
    implements $ObservationCopyWith<$Res> {
  factory _$ObservationCopyWith(
          _Observation value, $Res Function(_Observation) _then) =
      __$ObservationCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String projectId,
      String kind,
      String status,
      bool isHidden,
      DateTime createdAt,
      String? serverId,
      int? sequenceNumber,
      String? comment,
      int? classification,
      double? latitude,
      double? longitude});
}

/// @nodoc
class __$ObservationCopyWithImpl<$Res> implements _$ObservationCopyWith<$Res> {
  __$ObservationCopyWithImpl(this._self, this._then);

  final _Observation _self;
  final $Res Function(_Observation) _then;

  /// Create a copy of Observation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? projectId = null,
    Object? kind = null,
    Object? status = null,
    Object? isHidden = null,
    Object? createdAt = null,
    Object? serverId = freezed,
    Object? sequenceNumber = freezed,
    Object? comment = freezed,
    Object? classification = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_Observation(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: null == projectId
          ? _self.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isHidden: null == isHidden
          ? _self.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      serverId: freezed == serverId
          ? _self.serverId
          : serverId // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumber: freezed == sequenceNumber
          ? _self.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      classification: freezed == classification
          ? _self.classification
          : classification // ignore: cast_nullable_to_non_nullable
              as int?,
      latitude: freezed == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

// dart format on
