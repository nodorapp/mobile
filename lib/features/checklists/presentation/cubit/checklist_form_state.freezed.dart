// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistFormState()';
  }
}

/// @nodoc
class $ChecklistFormStateCopyWith<$Res> {
  $ChecklistFormStateCopyWith(
      ChecklistFormState _, $Res Function(ChecklistFormState) __);
}

/// Adds pattern-matching-related methods to [ChecklistFormState].
extension ChecklistFormStatePatterns on ChecklistFormState {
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
    TResult Function(ChecklistFormInitial value)? initial,
    TResult Function(ChecklistFormSubmitting value)? submitting,
    TResult Function(ChecklistFormSuccess value)? success,
    TResult Function(ChecklistFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistFormInitial() when initial != null:
        return initial(_that);
      case ChecklistFormSubmitting() when submitting != null:
        return submitting(_that);
      case ChecklistFormSuccess() when success != null:
        return success(_that);
      case ChecklistFormFailureState() when failure != null:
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
    required TResult Function(ChecklistFormInitial value) initial,
    required TResult Function(ChecklistFormSubmitting value) submitting,
    required TResult Function(ChecklistFormSuccess value) success,
    required TResult Function(ChecklistFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistFormInitial():
        return initial(_that);
      case ChecklistFormSubmitting():
        return submitting(_that);
      case ChecklistFormSuccess():
        return success(_that);
      case ChecklistFormFailureState():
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
    TResult? Function(ChecklistFormInitial value)? initial,
    TResult? Function(ChecklistFormSubmitting value)? submitting,
    TResult? Function(ChecklistFormSuccess value)? success,
    TResult? Function(ChecklistFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistFormInitial() when initial != null:
        return initial(_that);
      case ChecklistFormSubmitting() when submitting != null:
        return submitting(_that);
      case ChecklistFormSuccess() when success != null:
        return success(_that);
      case ChecklistFormFailureState() when failure != null:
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
      case ChecklistFormInitial() when initial != null:
        return initial();
      case ChecklistFormSubmitting() when submitting != null:
        return submitting();
      case ChecklistFormSuccess() when success != null:
        return success();
      case ChecklistFormFailureState() when failure != null:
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
      case ChecklistFormInitial():
        return initial();
      case ChecklistFormSubmitting():
        return submitting();
      case ChecklistFormSuccess():
        return success();
      case ChecklistFormFailureState():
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
      case ChecklistFormInitial() when initial != null:
        return initial();
      case ChecklistFormSubmitting() when submitting != null:
        return submitting();
      case ChecklistFormSuccess() when success != null:
        return success();
      case ChecklistFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChecklistFormInitial implements ChecklistFormState {
  const ChecklistFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistFormState.initial()';
  }
}

/// @nodoc

class ChecklistFormSubmitting implements ChecklistFormState {
  const ChecklistFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistFormState.submitting()';
  }
}

/// @nodoc

class ChecklistFormSuccess implements ChecklistFormState {
  const ChecklistFormSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistFormSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistFormState.success()';
  }
}

/// @nodoc

class ChecklistFormFailureState implements ChecklistFormState {
  const ChecklistFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ChecklistFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistFormFailureStateCopyWith<ChecklistFormFailureState> get copyWith =>
      _$ChecklistFormFailureStateCopyWithImpl<ChecklistFormFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ChecklistFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ChecklistFormFailureStateCopyWith<$Res>
    implements $ChecklistFormStateCopyWith<$Res> {
  factory $ChecklistFormFailureStateCopyWith(ChecklistFormFailureState value,
          $Res Function(ChecklistFormFailureState) _then) =
      _$ChecklistFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ChecklistFormFailureStateCopyWithImpl<$Res>
    implements $ChecklistFormFailureStateCopyWith<$Res> {
  _$ChecklistFormFailureStateCopyWithImpl(this._self, this._then);

  final ChecklistFormFailureState _self;
  final $Res Function(ChecklistFormFailureState) _then;

  /// Create a copy of ChecklistFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ChecklistFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ChecklistFormState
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
