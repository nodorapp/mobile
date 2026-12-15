// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationDetailState()';
  }
}

/// @nodoc
class $ObservationDetailStateCopyWith<$Res> {
  $ObservationDetailStateCopyWith(
      ObservationDetailState _, $Res Function(ObservationDetailState) __);
}

/// Adds pattern-matching-related methods to [ObservationDetailState].
extension ObservationDetailStatePatterns on ObservationDetailState {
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
    TResult Function(ObservationDetailInitial value)? initial,
    TResult Function(ObservationDetailHiding value)? hiding,
    TResult Function(ObservationDetailHidden value)? hidden,
    TResult Function(ObservationDetailFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial() when initial != null:
        return initial(_that);
      case ObservationDetailHiding() when hiding != null:
        return hiding(_that);
      case ObservationDetailHidden() when hidden != null:
        return hidden(_that);
      case ObservationDetailFailureState() when failure != null:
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
    required TResult Function(ObservationDetailInitial value) initial,
    required TResult Function(ObservationDetailHiding value) hiding,
    required TResult Function(ObservationDetailHidden value) hidden,
    required TResult Function(ObservationDetailFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial():
        return initial(_that);
      case ObservationDetailHiding():
        return hiding(_that);
      case ObservationDetailHidden():
        return hidden(_that);
      case ObservationDetailFailureState():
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
    TResult? Function(ObservationDetailInitial value)? initial,
    TResult? Function(ObservationDetailHiding value)? hiding,
    TResult? Function(ObservationDetailHidden value)? hidden,
    TResult? Function(ObservationDetailFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial() when initial != null:
        return initial(_that);
      case ObservationDetailHiding() when hiding != null:
        return hiding(_that);
      case ObservationDetailHidden() when hidden != null:
        return hidden(_that);
      case ObservationDetailFailureState() when failure != null:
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
    TResult Function()? hiding,
    TResult Function()? hidden,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial() when initial != null:
        return initial();
      case ObservationDetailHiding() when hiding != null:
        return hiding();
      case ObservationDetailHidden() when hidden != null:
        return hidden();
      case ObservationDetailFailureState() when failure != null:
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
    required TResult Function() hiding,
    required TResult Function() hidden,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial():
        return initial();
      case ObservationDetailHiding():
        return hiding();
      case ObservationDetailHidden():
        return hidden();
      case ObservationDetailFailureState():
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
    TResult? Function()? hiding,
    TResult? Function()? hidden,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationDetailInitial() when initial != null:
        return initial();
      case ObservationDetailHiding() when hiding != null:
        return hiding();
      case ObservationDetailHidden() when hidden != null:
        return hidden();
      case ObservationDetailFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ObservationDetailInitial implements ObservationDetailState {
  const ObservationDetailInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationDetailInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationDetailState.initial()';
  }
}

/// @nodoc

class ObservationDetailHiding implements ObservationDetailState {
  const ObservationDetailHiding();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationDetailHiding);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationDetailState.hiding()';
  }
}

/// @nodoc

class ObservationDetailHidden implements ObservationDetailState {
  const ObservationDetailHidden();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationDetailHidden);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationDetailState.hidden()';
  }
}

/// @nodoc

class ObservationDetailFailureState implements ObservationDetailState {
  const ObservationDetailFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ObservationDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationDetailFailureStateCopyWith<ObservationDetailFailureState>
      get copyWith => _$ObservationDetailFailureStateCopyWithImpl<
          ObservationDetailFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationDetailFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ObservationDetailState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ObservationDetailFailureStateCopyWith<$Res>
    implements $ObservationDetailStateCopyWith<$Res> {
  factory $ObservationDetailFailureStateCopyWith(
          ObservationDetailFailureState value,
          $Res Function(ObservationDetailFailureState) _then) =
      _$ObservationDetailFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ObservationDetailFailureStateCopyWithImpl<$Res>
    implements $ObservationDetailFailureStateCopyWith<$Res> {
  _$ObservationDetailFailureStateCopyWithImpl(this._self, this._then);

  final ObservationDetailFailureState _self;
  final $Res Function(ObservationDetailFailureState) _then;

  /// Create a copy of ObservationDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ObservationDetailFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ObservationDetailState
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
