// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minutes_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinutesListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinutesListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinutesListState()';
  }
}

/// @nodoc
class $MinutesListStateCopyWith<$Res> {
  $MinutesListStateCopyWith(
      MinutesListState _, $Res Function(MinutesListState) __);
}

/// Adds pattern-matching-related methods to [MinutesListState].
extension MinutesListStatePatterns on MinutesListState {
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
    TResult Function(MinutesListInitial value)? initial,
    TResult Function(MinutesListLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial() when initial != null:
        return initial(_that);
      case MinutesListLoaded() when loaded != null:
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
    required TResult Function(MinutesListInitial value) initial,
    required TResult Function(MinutesListLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial():
        return initial(_that);
      case MinutesListLoaded():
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
    TResult? Function(MinutesListInitial value)? initial,
    TResult? Function(MinutesListLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial() when initial != null:
        return initial(_that);
      case MinutesListLoaded() when loaded != null:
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
    TResult Function(List<Minute> minutes)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial() when initial != null:
        return initial();
      case MinutesListLoaded() when loaded != null:
        return loaded(_that.minutes);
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
    required TResult Function(List<Minute> minutes) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial():
        return initial();
      case MinutesListLoaded():
        return loaded(_that.minutes);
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
    TResult? Function(List<Minute> minutes)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case MinutesListInitial() when initial != null:
        return initial();
      case MinutesListLoaded() when loaded != null:
        return loaded(_that.minutes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class MinutesListInitial implements MinutesListState {
  const MinutesListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinutesListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinutesListState.initial()';
  }
}

/// @nodoc

class MinutesListLoaded implements MinutesListState {
  const MinutesListLoaded(final List<Minute> minutes) : _minutes = minutes;

  final List<Minute> _minutes;
  List<Minute> get minutes {
    if (_minutes is EqualUnmodifiableListView) return _minutes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_minutes);
  }

  /// Create a copy of MinutesListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinutesListLoadedCopyWith<MinutesListLoaded> get copyWith =>
      _$MinutesListLoadedCopyWithImpl<MinutesListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinutesListLoaded &&
            const DeepCollectionEquality().equals(other._minutes, _minutes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_minutes));

  @override
  String toString() {
    return 'MinutesListState.loaded(minutes: $minutes)';
  }
}

/// @nodoc
abstract mixin class $MinutesListLoadedCopyWith<$Res>
    implements $MinutesListStateCopyWith<$Res> {
  factory $MinutesListLoadedCopyWith(
          MinutesListLoaded value, $Res Function(MinutesListLoaded) _then) =
      _$MinutesListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Minute> minutes});
}

/// @nodoc
class _$MinutesListLoadedCopyWithImpl<$Res>
    implements $MinutesListLoadedCopyWith<$Res> {
  _$MinutesListLoadedCopyWithImpl(this._self, this._then);

  final MinutesListLoaded _self;
  final $Res Function(MinutesListLoaded) _then;

  /// Create a copy of MinutesListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? minutes = null,
  }) {
    return _then(MinutesListLoaded(
      null == minutes
          ? _self._minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as List<Minute>,
    ));
  }
}

// dart format on
