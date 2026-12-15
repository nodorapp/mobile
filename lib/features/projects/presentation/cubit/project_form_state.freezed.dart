// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectFormState()';
  }
}

/// @nodoc
class $ProjectFormStateCopyWith<$Res> {
  $ProjectFormStateCopyWith(
      ProjectFormState _, $Res Function(ProjectFormState) __);
}

/// Adds pattern-matching-related methods to [ProjectFormState].
extension ProjectFormStatePatterns on ProjectFormState {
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
    TResult Function(ProjectFormInitial value)? initial,
    TResult Function(ProjectFormSubmitting value)? submitting,
    TResult Function(ProjectFormSuccess value)? success,
    TResult Function(ProjectFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectFormInitial() when initial != null:
        return initial(_that);
      case ProjectFormSubmitting() when submitting != null:
        return submitting(_that);
      case ProjectFormSuccess() when success != null:
        return success(_that);
      case ProjectFormFailureState() when failure != null:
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
    required TResult Function(ProjectFormInitial value) initial,
    required TResult Function(ProjectFormSubmitting value) submitting,
    required TResult Function(ProjectFormSuccess value) success,
    required TResult Function(ProjectFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectFormInitial():
        return initial(_that);
      case ProjectFormSubmitting():
        return submitting(_that);
      case ProjectFormSuccess():
        return success(_that);
      case ProjectFormFailureState():
        return failure(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProjectFormInitial value)? initial,
    TResult? Function(ProjectFormSubmitting value)? submitting,
    TResult? Function(ProjectFormSuccess value)? success,
    TResult? Function(ProjectFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectFormInitial() when initial != null:
        return initial(_that);
      case ProjectFormSubmitting() when submitting != null:
        return submitting(_that);
      case ProjectFormSuccess() when success != null:
        return success(_that);
      case ProjectFormFailureState() when failure != null:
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
      case ProjectFormInitial() when initial != null:
        return initial();
      case ProjectFormSubmitting() when submitting != null:
        return submitting();
      case ProjectFormSuccess() when success != null:
        return success();
      case ProjectFormFailureState() when failure != null:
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
      case ProjectFormInitial():
        return initial();
      case ProjectFormSubmitting():
        return submitting();
      case ProjectFormSuccess():
        return success();
      case ProjectFormFailureState():
        return failure(_that.failure);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? submitting,
    TResult? Function()? success,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectFormInitial() when initial != null:
        return initial();
      case ProjectFormSubmitting() when submitting != null:
        return submitting();
      case ProjectFormSuccess() when success != null:
        return success();
      case ProjectFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ProjectFormInitial implements ProjectFormState {
  const ProjectFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectFormState.initial()';
  }
}

/// @nodoc

class ProjectFormSubmitting implements ProjectFormState {
  const ProjectFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectFormState.submitting()';
  }
}

/// @nodoc

class ProjectFormSuccess implements ProjectFormState {
  const ProjectFormSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectFormSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectFormState.success()';
  }
}

/// @nodoc

class ProjectFormFailureState implements ProjectFormState {
  const ProjectFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ProjectFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectFormFailureStateCopyWith<ProjectFormFailureState> get copyWith =>
      _$ProjectFormFailureStateCopyWithImpl<ProjectFormFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ProjectFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ProjectFormFailureStateCopyWith<$Res>
    implements $ProjectFormStateCopyWith<$Res> {
  factory $ProjectFormFailureStateCopyWith(ProjectFormFailureState value,
          $Res Function(ProjectFormFailureState) _then) =
      _$ProjectFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ProjectFormFailureStateCopyWithImpl<$Res>
    implements $ProjectFormFailureStateCopyWith<$Res> {
  _$ProjectFormFailureStateCopyWithImpl(this._self, this._then);

  final ProjectFormFailureState _self;
  final $Res Function(ProjectFormFailureState) _then;

  /// Create a copy of ProjectFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ProjectFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ProjectFormState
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
