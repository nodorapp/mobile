// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationFormState()';
  }
}

/// @nodoc
class $ObservationFormStateCopyWith<$Res> {
  $ObservationFormStateCopyWith(
      ObservationFormState _, $Res Function(ObservationFormState) __);
}

/// Adds pattern-matching-related methods to [ObservationFormState].
extension ObservationFormStatePatterns on ObservationFormState {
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
    TResult Function(ObservationFormInitial value)? initial,
    TResult Function(ObservationFormSubmitting value)? submitting,
    TResult Function(ObservationFormSuccess value)? success,
    TResult Function(ObservationFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial() when initial != null:
        return initial(_that);
      case ObservationFormSubmitting() when submitting != null:
        return submitting(_that);
      case ObservationFormSuccess() when success != null:
        return success(_that);
      case ObservationFormFailureState() when failure != null:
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
    required TResult Function(ObservationFormInitial value) initial,
    required TResult Function(ObservationFormSubmitting value) submitting,
    required TResult Function(ObservationFormSuccess value) success,
    required TResult Function(ObservationFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial():
        return initial(_that);
      case ObservationFormSubmitting():
        return submitting(_that);
      case ObservationFormSuccess():
        return success(_that);
      case ObservationFormFailureState():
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
    TResult? Function(ObservationFormInitial value)? initial,
    TResult? Function(ObservationFormSubmitting value)? submitting,
    TResult? Function(ObservationFormSuccess value)? success,
    TResult? Function(ObservationFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial() when initial != null:
        return initial(_that);
      case ObservationFormSubmitting() when submitting != null:
        return submitting(_that);
      case ObservationFormSuccess() when success != null:
        return success(_that);
      case ObservationFormFailureState() when failure != null:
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
    TResult Function()? submitting,
    TResult Function()? success,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial() when initial != null:
        return initial();
      case ObservationFormSubmitting() when submitting != null:
        return submitting();
      case ObservationFormSuccess() when success != null:
        return success();
      case ObservationFormFailureState() when failure != null:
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
    required TResult Function() submitting,
    required TResult Function() success,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial():
        return initial();
      case ObservationFormSubmitting():
        return submitting();
      case ObservationFormSuccess():
        return success();
      case ObservationFormFailureState():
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
    TResult? Function()? submitting,
    TResult? Function()? success,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationFormInitial() when initial != null:
        return initial();
      case ObservationFormSubmitting() when submitting != null:
        return submitting();
      case ObservationFormSuccess() when success != null:
        return success();
      case ObservationFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ObservationFormInitial implements ObservationFormState {
  const ObservationFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationFormState.initial()';
  }
}

/// @nodoc

class ObservationFormSubmitting implements ObservationFormState {
  const ObservationFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationFormState.submitting()';
  }
}

/// @nodoc

class ObservationFormSuccess implements ObservationFormState {
  const ObservationFormSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationFormSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationFormState.success()';
  }
}

/// @nodoc

class ObservationFormFailureState implements ObservationFormState {
  const ObservationFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ObservationFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationFormFailureStateCopyWith<ObservationFormFailureState>
      get copyWith => _$ObservationFormFailureStateCopyWithImpl<
          ObservationFormFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ObservationFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ObservationFormFailureStateCopyWith<$Res>
    implements $ObservationFormStateCopyWith<$Res> {
  factory $ObservationFormFailureStateCopyWith(
          ObservationFormFailureState value,
          $Res Function(ObservationFormFailureState) _then) =
      _$ObservationFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ObservationFormFailureStateCopyWithImpl<$Res>
    implements $ObservationFormFailureStateCopyWith<$Res> {
  _$ObservationFormFailureStateCopyWithImpl(this._self, this._then);

  final ObservationFormFailureState _self;
  final $Res Function(ObservationFormFailureState) _then;

  /// Create a copy of ObservationFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ObservationFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ObservationFormState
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
