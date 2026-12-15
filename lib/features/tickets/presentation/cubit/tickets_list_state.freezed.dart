// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tickets_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TicketsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketsListState()';
  }
}

/// @nodoc
class $TicketsListStateCopyWith<$Res> {
  $TicketsListStateCopyWith(
      TicketsListState _, $Res Function(TicketsListState) __);
}

/// Adds pattern-matching-related methods to [TicketsListState].
extension TicketsListStatePatterns on TicketsListState {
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
    TResult Function(TicketsListInitial value)? initial,
    TResult Function(TicketsListLoading value)? loading,
    TResult Function(TicketsListLoaded value)? loaded,
    TResult Function(TicketsListFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial() when initial != null:
        return initial(_that);
      case TicketsListLoading() when loading != null:
        return loading(_that);
      case TicketsListLoaded() when loaded != null:
        return loaded(_that);
      case TicketsListFailureState() when failure != null:
        return failure(_that);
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
    required TResult Function(TicketsListInitial value) initial,
    required TResult Function(TicketsListLoading value) loading,
    required TResult Function(TicketsListLoaded value) loaded,
    required TResult Function(TicketsListFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial():
        return initial(_that);
      case TicketsListLoading():
        return loading(_that);
      case TicketsListLoaded():
        return loaded(_that);
      case TicketsListFailureState():
        return failure(_that);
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
    TResult? Function(TicketsListInitial value)? initial,
    TResult? Function(TicketsListLoading value)? loading,
    TResult? Function(TicketsListLoaded value)? loaded,
    TResult? Function(TicketsListFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial() when initial != null:
        return initial(_that);
      case TicketsListLoading() when loading != null:
        return loading(_that);
      case TicketsListLoaded() when loaded != null:
        return loaded(_that);
      case TicketsListFailureState() when failure != null:
        return failure(_that);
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
    TResult Function()? loading,
    TResult Function(List<Ticket> tickets)? loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial() when initial != null:
        return initial();
      case TicketsListLoading() when loading != null:
        return loading();
      case TicketsListLoaded() when loaded != null:
        return loaded(_that.tickets);
      case TicketsListFailureState() when failure != null:
        return failure(_that.failure);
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
    required TResult Function() loading,
    required TResult Function(List<Ticket> tickets) loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial():
        return initial();
      case TicketsListLoading():
        return loading();
      case TicketsListLoaded():
        return loaded(_that.tickets);
      case TicketsListFailureState():
        return failure(_that.failure);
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
    TResult? Function()? loading,
    TResult? Function(List<Ticket> tickets)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketsListInitial() when initial != null:
        return initial();
      case TicketsListLoading() when loading != null:
        return loading();
      case TicketsListLoaded() when loaded != null:
        return loaded(_that.tickets);
      case TicketsListFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TicketsListInitial implements TicketsListState {
  const TicketsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketsListState.initial()';
  }
}

/// @nodoc

class TicketsListLoading implements TicketsListState {
  const TicketsListLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketsListLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketsListState.loading()';
  }
}

/// @nodoc

class TicketsListLoaded implements TicketsListState {
  const TicketsListLoaded(final List<Ticket> tickets) : _tickets = tickets;

  final List<Ticket> _tickets;
  List<Ticket> get tickets {
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tickets);
  }

  /// Create a copy of TicketsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketsListLoadedCopyWith<TicketsListLoaded> get copyWith =>
      _$TicketsListLoadedCopyWithImpl<TicketsListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketsListLoaded &&
            const DeepCollectionEquality().equals(other._tickets, _tickets));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tickets));

  @override
  String toString() {
    return 'TicketsListState.loaded(tickets: $tickets)';
  }
}

/// @nodoc
abstract mixin class $TicketsListLoadedCopyWith<$Res>
    implements $TicketsListStateCopyWith<$Res> {
  factory $TicketsListLoadedCopyWith(
          TicketsListLoaded value, $Res Function(TicketsListLoaded) _then) =
      _$TicketsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Ticket> tickets});
}

/// @nodoc
class _$TicketsListLoadedCopyWithImpl<$Res>
    implements $TicketsListLoadedCopyWith<$Res> {
  _$TicketsListLoadedCopyWithImpl(this._self, this._then);

  final TicketsListLoaded _self;
  final $Res Function(TicketsListLoaded) _then;

  /// Create a copy of TicketsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tickets = null,
  }) {
    return _then(TicketsListLoaded(
      null == tickets
          ? _self._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<Ticket>,
    ));
  }
}

/// @nodoc

class TicketsListFailureState implements TicketsListState {
  const TicketsListFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of TicketsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketsListFailureStateCopyWith<TicketsListFailureState> get copyWith =>
      _$TicketsListFailureStateCopyWithImpl<TicketsListFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketsListFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'TicketsListState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $TicketsListFailureStateCopyWith<$Res>
    implements $TicketsListStateCopyWith<$Res> {
  factory $TicketsListFailureStateCopyWith(TicketsListFailureState value,
          $Res Function(TicketsListFailureState) _then) =
      _$TicketsListFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$TicketsListFailureStateCopyWithImpl<$Res>
    implements $TicketsListFailureStateCopyWith<$Res> {
  _$TicketsListFailureStateCopyWithImpl(this._self, this._then);

  final TicketsListFailureState _self;
  final $Res Function(TicketsListFailureState) _then;

  /// Create a copy of TicketsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(TicketsListFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of TicketsListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppFailureCopyWith<$Res> get failure {
    return $AppFailureCopyWith<$Res>(_self.failure, (value) {
      return _then(_self.copyWith(failure: value));
    });
  }
}

// dart format on
