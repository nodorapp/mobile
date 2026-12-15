// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinutePoint {
  String get id;
  String get minuteId;
  int get position;
  String get point;
  String? get conclusion;

  /// Create a copy of MinutePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinutePointCopyWith<MinutePoint> get copyWith =>
      _$MinutePointCopyWithImpl<MinutePoint>(this as MinutePoint, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinutePoint &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.minuteId, minuteId) ||
                other.minuteId == minuteId) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.conclusion, conclusion) ||
                other.conclusion == conclusion));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, minuteId, position, point, conclusion);

  @override
  String toString() {
    return 'MinutePoint(id: $id, minuteId: $minuteId, position: $position, point: $point, conclusion: $conclusion)';
  }
}

/// @nodoc
abstract mixin class $MinutePointCopyWith<$Res> {
  factory $MinutePointCopyWith(
          MinutePoint value, $Res Function(MinutePoint) _then) =
      _$MinutePointCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String minuteId,
      int position,
      String point,
      String? conclusion});
}

/// @nodoc
class _$MinutePointCopyWithImpl<$Res> implements $MinutePointCopyWith<$Res> {
  _$MinutePointCopyWithImpl(this._self, this._then);

  final MinutePoint _self;
  final $Res Function(MinutePoint) _then;

  /// Create a copy of MinutePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? minuteId = null,
    Object? position = null,
    Object? point = null,
    Object? conclusion = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      minuteId: null == minuteId
          ? _self.minuteId
          : minuteId // ignore: cast_nullable_to_non_nullable
              as String,
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as int,
      point: null == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as String,
      conclusion: freezed == conclusion
          ? _self.conclusion
          : conclusion // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MinutePoint].
extension MinutePointPatterns on MinutePoint {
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
    TResult Function(_MinutePoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinutePoint() when $default != null:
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
    TResult Function(_MinutePoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePoint():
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
    TResult? Function(_MinutePoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePoint() when $default != null:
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
    TResult Function(String id, String minuteId, int position, String point,
            String? conclusion)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinutePoint() when $default != null:
        return $default(_that.id, _that.minuteId, _that.position, _that.point,
            _that.conclusion);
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
    TResult Function(String id, String minuteId, int position, String point,
            String? conclusion)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePoint():
        return $default(_that.id, _that.minuteId, _that.position, _that.point,
            _that.conclusion);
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
    TResult? Function(String id, String minuteId, int position, String point,
            String? conclusion)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePoint() when $default != null:
        return $default(_that.id, _that.minuteId, _that.position, _that.point,
            _that.conclusion);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MinutePoint implements MinutePoint {
  const _MinutePoint(
      {required this.id,
      required this.minuteId,
      required this.position,
      required this.point,
      this.conclusion});

  @override
  final String id;
  @override
  final String minuteId;
  @override
  final int position;
  @override
  final String point;
  @override
  final String? conclusion;

  /// Create a copy of MinutePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MinutePointCopyWith<_MinutePoint> get copyWith =>
      __$MinutePointCopyWithImpl<_MinutePoint>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MinutePoint &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.minuteId, minuteId) ||
                other.minuteId == minuteId) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.conclusion, conclusion) ||
                other.conclusion == conclusion));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, minuteId, position, point, conclusion);

  @override
  String toString() {
    return 'MinutePoint(id: $id, minuteId: $minuteId, position: $position, point: $point, conclusion: $conclusion)';
  }
}

/// @nodoc
abstract mixin class _$MinutePointCopyWith<$Res>
    implements $MinutePointCopyWith<$Res> {
  factory _$MinutePointCopyWith(
          _MinutePoint value, $Res Function(_MinutePoint) _then) =
      __$MinutePointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String minuteId,
      int position,
      String point,
      String? conclusion});
}

/// @nodoc
class __$MinutePointCopyWithImpl<$Res> implements _$MinutePointCopyWith<$Res> {
  __$MinutePointCopyWithImpl(this._self, this._then);

  final _MinutePoint _self;
  final $Res Function(_MinutePoint) _then;

  /// Create a copy of MinutePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? minuteId = null,
    Object? position = null,
    Object? point = null,
    Object? conclusion = freezed,
  }) {
    return _then(_MinutePoint(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      minuteId: null == minuteId
          ? _self.minuteId
          : minuteId // ignore: cast_nullable_to_non_nullable
              as String,
      position: null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as int,
      point: null == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as String,
      conclusion: freezed == conclusion
          ? _self.conclusion
          : conclusion // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$MinutePointInput {
  String get point;
  String? get conclusion;

  /// Create a copy of MinutePointInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinutePointInputCopyWith<MinutePointInput> get copyWith =>
      _$MinutePointInputCopyWithImpl<MinutePointInput>(
          this as MinutePointInput, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinutePointInput &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.conclusion, conclusion) ||
                other.conclusion == conclusion));
  }

  @override
  int get hashCode => Object.hash(runtimeType, point, conclusion);

  @override
  String toString() {
    return 'MinutePointInput(point: $point, conclusion: $conclusion)';
  }
}

/// @nodoc
abstract mixin class $MinutePointInputCopyWith<$Res> {
  factory $MinutePointInputCopyWith(
          MinutePointInput value, $Res Function(MinutePointInput) _then) =
      _$MinutePointInputCopyWithImpl;
  @useResult
  $Res call({String point, String? conclusion});
}

/// @nodoc
class _$MinutePointInputCopyWithImpl<$Res>
    implements $MinutePointInputCopyWith<$Res> {
  _$MinutePointInputCopyWithImpl(this._self, this._then);

  final MinutePointInput _self;
  final $Res Function(MinutePointInput) _then;

  /// Create a copy of MinutePointInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? point = null,
    Object? conclusion = freezed,
  }) {
    return _then(_self.copyWith(
      point: null == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as String,
      conclusion: freezed == conclusion
          ? _self.conclusion
          : conclusion // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MinutePointInput].
extension MinutePointInputPatterns on MinutePointInput {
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
    TResult Function(_MinutePointInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput() when $default != null:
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
    TResult Function(_MinutePointInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput():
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
    TResult? Function(_MinutePointInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput() when $default != null:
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
    TResult Function(String point, String? conclusion)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput() when $default != null:
        return $default(_that.point, _that.conclusion);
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
    TResult Function(String point, String? conclusion) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput():
        return $default(_that.point, _that.conclusion);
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
    TResult? Function(String point, String? conclusion)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinutePointInput() when $default != null:
        return $default(_that.point, _that.conclusion);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MinutePointInput implements MinutePointInput {
  const _MinutePointInput({required this.point, this.conclusion});

  @override
  final String point;
  @override
  final String? conclusion;

  /// Create a copy of MinutePointInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MinutePointInputCopyWith<_MinutePointInput> get copyWith =>
      __$MinutePointInputCopyWithImpl<_MinutePointInput>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MinutePointInput &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.conclusion, conclusion) ||
                other.conclusion == conclusion));
  }

  @override
  int get hashCode => Object.hash(runtimeType, point, conclusion);

  @override
  String toString() {
    return 'MinutePointInput(point: $point, conclusion: $conclusion)';
  }
}

/// @nodoc
abstract mixin class _$MinutePointInputCopyWith<$Res>
    implements $MinutePointInputCopyWith<$Res> {
  factory _$MinutePointInputCopyWith(
          _MinutePointInput value, $Res Function(_MinutePointInput) _then) =
      __$MinutePointInputCopyWithImpl;
  @override
  @useResult
  $Res call({String point, String? conclusion});
}

/// @nodoc
class __$MinutePointInputCopyWithImpl<$Res>
    implements _$MinutePointInputCopyWith<$Res> {
  __$MinutePointInputCopyWithImpl(this._self, this._then);

  final _MinutePointInput _self;
  final $Res Function(_MinutePointInput) _then;

  /// Create a copy of MinutePointInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? point = null,
    Object? conclusion = freezed,
  }) {
    return _then(_MinutePointInput(
      point: null == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as String,
      conclusion: freezed == conclusion
          ? _self.conclusion
          : conclusion // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
