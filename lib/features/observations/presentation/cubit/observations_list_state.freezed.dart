// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observations_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationsListState()';
  }
}

/// @nodoc
class $ObservationsListStateCopyWith<$Res> {
  $ObservationsListStateCopyWith(
      ObservationsListState _, $Res Function(ObservationsListState) __);
}

/// Adds pattern-matching-related methods to [ObservationsListState].
extension ObservationsListStatePatterns on ObservationsListState {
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
    TResult Function(ObservationsListInitial value)? initial,
    TResult Function(ObservationsListLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial() when initial != null:
        return initial(_that);
      case ObservationsListLoaded() when loaded != null:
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
    required TResult Function(ObservationsListInitial value) initial,
    required TResult Function(ObservationsListLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial():
        return initial(_that);
      case ObservationsListLoaded():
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
    TResult? Function(ObservationsListInitial value)? initial,
    TResult? Function(ObservationsListLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial() when initial != null:
        return initial(_that);
      case ObservationsListLoaded() when loaded != null:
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
    TResult Function(List<Observation> observations)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial() when initial != null:
        return initial();
      case ObservationsListLoaded() when loaded != null:
        return loaded(_that.observations);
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
    required TResult Function(List<Observation> observations) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial():
        return initial();
      case ObservationsListLoaded():
        return loaded(_that.observations);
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
    TResult? Function(List<Observation> observations)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationsListInitial() when initial != null:
        return initial();
      case ObservationsListLoaded() when loaded != null:
        return loaded(_that.observations);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ObservationsListInitial implements ObservationsListState {
  const ObservationsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationsListState.initial()';
  }
}

/// @nodoc

class ObservationsListLoaded implements ObservationsListState {
  const ObservationsListLoaded(final List<Observation> observations)
      : _observations = observations;

  final List<Observation> _observations;
  List<Observation> get observations {
    if (_observations is EqualUnmodifiableListView) return _observations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_observations);
  }

  /// Create a copy of ObservationsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationsListLoadedCopyWith<ObservationsListLoaded> get copyWith =>
      _$ObservationsListLoadedCopyWithImpl<ObservationsListLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationsListLoaded &&
            const DeepCollectionEquality()
                .equals(other._observations, _observations));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_observations));

  @override
  String toString() {
    return 'ObservationsListState.loaded(observations: $observations)';
  }
}

/// @nodoc
abstract mixin class $ObservationsListLoadedCopyWith<$Res>
    implements $ObservationsListStateCopyWith<$Res> {
  factory $ObservationsListLoadedCopyWith(ObservationsListLoaded value,
          $Res Function(ObservationsListLoaded) _then) =
      _$ObservationsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Observation> observations});
}

/// @nodoc
class _$ObservationsListLoadedCopyWithImpl<$Res>
    implements $ObservationsListLoadedCopyWith<$Res> {
  _$ObservationsListLoadedCopyWithImpl(this._self, this._then);

  final ObservationsListLoaded _self;
  final $Res Function(ObservationsListLoaded) _then;

  /// Create a copy of ObservationsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? observations = null,
  }) {
    return _then(ObservationsListLoaded(
      null == observations
          ? _self._observations
          : observations // ignore: cast_nullable_to_non_nullable
              as List<Observation>,
    ));
  }
}

// dart format on
