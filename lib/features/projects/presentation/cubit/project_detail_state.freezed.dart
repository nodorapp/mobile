// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState()';
  }
}

/// @nodoc
class $ProjectDetailStateCopyWith<$Res> {
  $ProjectDetailStateCopyWith(
      ProjectDetailState _, $Res Function(ProjectDetailState) __);
}

/// Adds pattern-matching-related methods to [ProjectDetailState].
extension ProjectDetailStatePatterns on ProjectDetailState {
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
    TResult Function(ProjectDetailInitial value)? initial,
    TResult Function(ProjectDetailDeleting value)? deleting,
    TResult Function(ProjectDetailDeleted value)? deleted,
    TResult Function(ProjectDetailLocationConfirmed value)? locationConfirmed,
    TResult Function(ProjectDetailProgressLogged value)? progressLogged,
    TResult Function(ProjectDetailFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial() when initial != null:
        return initial(_that);
      case ProjectDetailDeleting() when deleting != null:
        return deleting(_that);
      case ProjectDetailDeleted() when deleted != null:
        return deleted(_that);
      case ProjectDetailLocationConfirmed() when locationConfirmed != null:
        return locationConfirmed(_that);
      case ProjectDetailProgressLogged() when progressLogged != null:
        return progressLogged(_that);
      case ProjectDetailFailureState() when failure != null:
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
    required TResult Function(ProjectDetailInitial value) initial,
    required TResult Function(ProjectDetailDeleting value) deleting,
    required TResult Function(ProjectDetailDeleted value) deleted,
    required TResult Function(ProjectDetailLocationConfirmed value)
        locationConfirmed,
    required TResult Function(ProjectDetailProgressLogged value) progressLogged,
    required TResult Function(ProjectDetailFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial():
        return initial(_that);
      case ProjectDetailDeleting():
        return deleting(_that);
      case ProjectDetailDeleted():
        return deleted(_that);
      case ProjectDetailLocationConfirmed():
        return locationConfirmed(_that);
      case ProjectDetailProgressLogged():
        return progressLogged(_that);
      case ProjectDetailFailureState():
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
    TResult? Function(ProjectDetailInitial value)? initial,
    TResult? Function(ProjectDetailDeleting value)? deleting,
    TResult? Function(ProjectDetailDeleted value)? deleted,
    TResult? Function(ProjectDetailLocationConfirmed value)? locationConfirmed,
    TResult? Function(ProjectDetailProgressLogged value)? progressLogged,
    TResult? Function(ProjectDetailFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial() when initial != null:
        return initial(_that);
      case ProjectDetailDeleting() when deleting != null:
        return deleting(_that);
      case ProjectDetailDeleted() when deleted != null:
        return deleted(_that);
      case ProjectDetailLocationConfirmed() when locationConfirmed != null:
        return locationConfirmed(_that);
      case ProjectDetailProgressLogged() when progressLogged != null:
        return progressLogged(_that);
      case ProjectDetailFailureState() when failure != null:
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
    TResult Function()? deleting,
    TResult Function()? deleted,
    TResult Function()? locationConfirmed,
    TResult Function()? progressLogged,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial() when initial != null:
        return initial();
      case ProjectDetailDeleting() when deleting != null:
        return deleting();
      case ProjectDetailDeleted() when deleted != null:
        return deleted();
      case ProjectDetailLocationConfirmed() when locationConfirmed != null:
        return locationConfirmed();
      case ProjectDetailProgressLogged() when progressLogged != null:
        return progressLogged();
      case ProjectDetailFailureState() when failure != null:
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
    required TResult Function() deleting,
    required TResult Function() deleted,
    required TResult Function() locationConfirmed,
    required TResult Function() progressLogged,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial():
        return initial();
      case ProjectDetailDeleting():
        return deleting();
      case ProjectDetailDeleted():
        return deleted();
      case ProjectDetailLocationConfirmed():
        return locationConfirmed();
      case ProjectDetailProgressLogged():
        return progressLogged();
      case ProjectDetailFailureState():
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
    TResult? Function()? deleting,
    TResult? Function()? deleted,
    TResult? Function()? locationConfirmed,
    TResult? Function()? progressLogged,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectDetailInitial() when initial != null:
        return initial();
      case ProjectDetailDeleting() when deleting != null:
        return deleting();
      case ProjectDetailDeleted() when deleted != null:
        return deleted();
      case ProjectDetailLocationConfirmed() when locationConfirmed != null:
        return locationConfirmed();
      case ProjectDetailProgressLogged() when progressLogged != null:
        return progressLogged();
      case ProjectDetailFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ProjectDetailInitial implements ProjectDetailState {
  const ProjectDetailInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectDetailInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState.initial()';
  }
}

/// @nodoc

class ProjectDetailDeleting implements ProjectDetailState {
  const ProjectDetailDeleting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectDetailDeleting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState.deleting()';
  }
}

/// @nodoc

class ProjectDetailDeleted implements ProjectDetailState {
  const ProjectDetailDeleted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectDetailDeleted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState.deleted()';
  }
}

/// @nodoc

class ProjectDetailLocationConfirmed implements ProjectDetailState {
  const ProjectDetailLocationConfirmed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectDetailLocationConfirmed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState.locationConfirmed()';
  }
}

/// @nodoc

class ProjectDetailProgressLogged implements ProjectDetailState {
  const ProjectDetailProgressLogged();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectDetailProgressLogged);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectDetailState.progressLogged()';
  }
}

/// @nodoc

class ProjectDetailFailureState implements ProjectDetailState {
  const ProjectDetailFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ProjectDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectDetailFailureStateCopyWith<ProjectDetailFailureState> get copyWith =>
      _$ProjectDetailFailureStateCopyWithImpl<ProjectDetailFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectDetailFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ProjectDetailState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ProjectDetailFailureStateCopyWith<$Res>
    implements $ProjectDetailStateCopyWith<$Res> {
  factory $ProjectDetailFailureStateCopyWith(ProjectDetailFailureState value,
          $Res Function(ProjectDetailFailureState) _then) =
      _$ProjectDetailFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ProjectDetailFailureStateCopyWithImpl<$Res>
    implements $ProjectDetailFailureStateCopyWith<$Res> {
  _$ProjectDetailFailureStateCopyWithImpl(this._self, this._then);

  final ProjectDetailFailureState _self;
  final $Res Function(ProjectDetailFailureState) _then;

  /// Create a copy of ProjectDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ProjectDetailFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ProjectDetailState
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
