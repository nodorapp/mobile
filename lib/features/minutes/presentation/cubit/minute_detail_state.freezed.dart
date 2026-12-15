// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinuteDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteDetailState()';
  }
}

/// @nodoc
class $MinuteDetailStateCopyWith<$Res> {
  $MinuteDetailStateCopyWith(
      MinuteDetailState _, $Res Function(MinuteDetailState) __);
}

/// Adds pattern-matching-related methods to [MinuteDetailState].
extension MinuteDetailStatePatterns on MinuteDetailState {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MinuteDetailInitial value)? initial,
    TResult Function(MinuteDetailLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial() when initial != null:
        return initial(_that);
      case MinuteDetailLoaded() when loaded != null:
        return loaded(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(MinuteDetailInitial value) initial,
    required TResult Function(MinuteDetailLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial():
        return initial(_that);
      case MinuteDetailLoaded():
        return loaded(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MinuteDetailInitial value)? initial,
    TResult? Function(MinuteDetailLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial() when initial != null:
        return initial(_that);
      case MinuteDetailLoaded() when loaded != null:
        return loaded(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            List<MinutePoint> points, List<MinuteParticipant> participants)?
        loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial() when initial != null:
        return initial();
      case MinuteDetailLoaded() when loaded != null:
        return loaded(_that.points, _that.participants);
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
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            List<MinutePoint> points, List<MinuteParticipant> participants)
        loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial():
        return initial();
      case MinuteDetailLoaded():
        return loaded(_that.points, _that.participants);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            List<MinutePoint> points, List<MinuteParticipant> participants)?
        loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteDetailInitial() when initial != null:
        return initial();
      case MinuteDetailLoaded() when loaded != null:
        return loaded(_that.points, _that.participants);
      case _:
        return null;
    }
  }
}

/// @nodoc

class MinuteDetailInitial implements MinuteDetailState {
  const MinuteDetailInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteDetailInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteDetailState.initial()';
  }
}

/// @nodoc

class MinuteDetailLoaded implements MinuteDetailState {
  const MinuteDetailLoaded(
      {required final List<MinutePoint> points,
      required final List<MinuteParticipant> participants})
      : _points = points,
        _participants = participants;

  final List<MinutePoint> _points;
  List<MinutePoint> get points {
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_points);
  }

  final List<MinuteParticipant> _participants;
  List<MinuteParticipant> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  /// Create a copy of MinuteDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteDetailLoadedCopyWith<MinuteDetailLoaded> get copyWith =>
      _$MinuteDetailLoadedCopyWithImpl<MinuteDetailLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteDetailLoaded &&
            const DeepCollectionEquality().equals(other._points, _points) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_points),
      const DeepCollectionEquality().hash(_participants));

  @override
  String toString() {
    return 'MinuteDetailState.loaded(points: $points, participants: $participants)';
  }
}

/// @nodoc
abstract mixin class $MinuteDetailLoadedCopyWith<$Res>
    implements $MinuteDetailStateCopyWith<$Res> {
  factory $MinuteDetailLoadedCopyWith(
          MinuteDetailLoaded value, $Res Function(MinuteDetailLoaded) _then) =
      _$MinuteDetailLoadedCopyWithImpl;
  @useResult
  $Res call({List<MinutePoint> points, List<MinuteParticipant> participants});
}

/// @nodoc
class _$MinuteDetailLoadedCopyWithImpl<$Res>
    implements $MinuteDetailLoadedCopyWith<$Res> {
  _$MinuteDetailLoadedCopyWithImpl(this._self, this._then);

  final MinuteDetailLoaded _self;
  final $Res Function(MinuteDetailLoaded) _then;

  /// Create a copy of MinuteDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? points = null,
    Object? participants = null,
  }) {
    return _then(MinuteDetailLoaded(
      points: null == points
          ? _self._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<MinutePoint>,
      participants: null == participants
          ? _self._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<MinuteParticipant>,
    ));
  }
}

// dart format on
