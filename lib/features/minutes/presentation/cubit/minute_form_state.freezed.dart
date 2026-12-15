// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinuteFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteFormState()';
  }
}

/// @nodoc
class $MinuteFormStateCopyWith<$Res> {
  $MinuteFormStateCopyWith(
      MinuteFormState _, $Res Function(MinuteFormState) __);
}

/// Adds pattern-matching-related methods to [MinuteFormState].
extension MinuteFormStatePatterns on MinuteFormState {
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
    TResult Function(MinuteFormInitial value)? initial,
    TResult Function(MinuteFormSubmitting value)? submitting,
    TResult Function(MinuteFormSuccess value)? success,
    TResult Function(MinuteFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinuteFormInitial() when initial != null:
        return initial(_that);
      case MinuteFormSubmitting() when submitting != null:
        return submitting(_that);
      case MinuteFormSuccess() when success != null:
        return success(_that);
      case MinuteFormFailureState() when failure != null:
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
    required TResult Function(MinuteFormInitial value) initial,
    required TResult Function(MinuteFormSubmitting value) submitting,
    required TResult Function(MinuteFormSuccess value) success,
    required TResult Function(MinuteFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteFormInitial():
        return initial(_that);
      case MinuteFormSubmitting():
        return submitting(_that);
      case MinuteFormSuccess():
        return success(_that);
      case MinuteFormFailureState():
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
    TResult? Function(MinuteFormInitial value)? initial,
    TResult? Function(MinuteFormSubmitting value)? submitting,
    TResult? Function(MinuteFormSuccess value)? success,
    TResult? Function(MinuteFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteFormInitial() when initial != null:
        return initial(_that);
      case MinuteFormSubmitting() when submitting != null:
        return submitting(_that);
      case MinuteFormSuccess() when success != null:
        return success(_that);
      case MinuteFormFailureState() when failure != null:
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
      case MinuteFormInitial() when initial != null:
        return initial();
      case MinuteFormSubmitting() when submitting != null:
        return submitting();
      case MinuteFormSuccess() when success != null:
        return success();
      case MinuteFormFailureState() when failure != null:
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
      case MinuteFormInitial():
        return initial();
      case MinuteFormSubmitting():
        return submitting();
      case MinuteFormSuccess():
        return success();
      case MinuteFormFailureState():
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
      case MinuteFormInitial() when initial != null:
        return initial();
      case MinuteFormSubmitting() when submitting != null:
        return submitting();
      case MinuteFormSuccess() when success != null:
        return success();
      case MinuteFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class MinuteFormInitial implements MinuteFormState {
  const MinuteFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteFormState.initial()';
  }
}

/// @nodoc

class MinuteFormSubmitting implements MinuteFormState {
  const MinuteFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteFormState.submitting()';
  }
}

/// @nodoc

class MinuteFormSuccess implements MinuteFormState {
  const MinuteFormSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MinuteFormSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteFormState.success()';
  }
}

/// @nodoc

class MinuteFormFailureState implements MinuteFormState {
  const MinuteFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of MinuteFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteFormFailureStateCopyWith<MinuteFormFailureState> get copyWith =>
      _$MinuteFormFailureStateCopyWithImpl<MinuteFormFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'MinuteFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $MinuteFormFailureStateCopyWith<$Res>
    implements $MinuteFormStateCopyWith<$Res> {
  factory $MinuteFormFailureStateCopyWith(MinuteFormFailureState value,
          $Res Function(MinuteFormFailureState) _then) =
      _$MinuteFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$MinuteFormFailureStateCopyWithImpl<$Res>
    implements $MinuteFormFailureStateCopyWith<$Res> {
  _$MinuteFormFailureStateCopyWithImpl(this._self, this._then);

  final MinuteFormFailureState _self;
  final $Res Function(MinuteFormFailureState) _then;

  /// Create a copy of MinuteFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(MinuteFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of MinuteFormState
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
