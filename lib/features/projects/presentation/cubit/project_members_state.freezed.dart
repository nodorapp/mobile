// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_members_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectMembersState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectMembersState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectMembersState()';
  }
}

/// @nodoc
class $ProjectMembersStateCopyWith<$Res> {
  $ProjectMembersStateCopyWith(
      ProjectMembersState _, $Res Function(ProjectMembersState) __);
}

/// Adds pattern-matching-related methods to [ProjectMembersState].
extension ProjectMembersStatePatterns on ProjectMembersState {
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
    TResult Function(ProjectMembersInitial value)? initial,
    TResult Function(ProjectMembersLoading value)? loading,
    TResult Function(ProjectMembersLoaded value)? loaded,
    TResult Function(ProjectMembersFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial() when initial != null:
        return initial(_that);
      case ProjectMembersLoading() when loading != null:
        return loading(_that);
      case ProjectMembersLoaded() when loaded != null:
        return loaded(_that);
      case ProjectMembersFailureState() when failure != null:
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
    required TResult Function(ProjectMembersInitial value) initial,
    required TResult Function(ProjectMembersLoading value) loading,
    required TResult Function(ProjectMembersLoaded value) loaded,
    required TResult Function(ProjectMembersFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial():
        return initial(_that);
      case ProjectMembersLoading():
        return loading(_that);
      case ProjectMembersLoaded():
        return loaded(_that);
      case ProjectMembersFailureState():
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
    TResult? Function(ProjectMembersInitial value)? initial,
    TResult? Function(ProjectMembersLoading value)? loading,
    TResult? Function(ProjectMembersLoaded value)? loaded,
    TResult? Function(ProjectMembersFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial() when initial != null:
        return initial(_that);
      case ProjectMembersLoading() when loading != null:
        return loading(_that);
      case ProjectMembersLoaded() when loaded != null:
        return loaded(_that);
      case ProjectMembersFailureState() when failure != null:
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
    TResult Function(List<ProjectMember> members)? loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial() when initial != null:
        return initial();
      case ProjectMembersLoading() when loading != null:
        return loading();
      case ProjectMembersLoaded() when loaded != null:
        return loaded(_that.members);
      case ProjectMembersFailureState() when failure != null:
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
    required TResult Function(List<ProjectMember> members) loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial():
        return initial();
      case ProjectMembersLoading():
        return loading();
      case ProjectMembersLoaded():
        return loaded(_that.members);
      case ProjectMembersFailureState():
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
    TResult? Function()? loading,
    TResult? Function(List<ProjectMember> members)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectMembersInitial() when initial != null:
        return initial();
      case ProjectMembersLoading() when loading != null:
        return loading();
      case ProjectMembersLoaded() when loaded != null:
        return loaded(_that.members);
      case ProjectMembersFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ProjectMembersInitial implements ProjectMembersState {
  const ProjectMembersInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectMembersInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectMembersState.initial()';
  }
}

/// @nodoc

class ProjectMembersLoading implements ProjectMembersState {
  const ProjectMembersLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectMembersLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectMembersState.loading()';
  }
}

/// @nodoc

class ProjectMembersLoaded implements ProjectMembersState {
  const ProjectMembersLoaded(final List<ProjectMember> members)
      : _members = members;

  final List<ProjectMember> _members;
  List<ProjectMember> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  /// Create a copy of ProjectMembersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectMembersLoadedCopyWith<ProjectMembersLoaded> get copyWith =>
      _$ProjectMembersLoadedCopyWithImpl<ProjectMembersLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectMembersLoaded &&
            const DeepCollectionEquality().equals(other._members, _members));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_members));

  @override
  String toString() {
    return 'ProjectMembersState.loaded(members: $members)';
  }
}

/// @nodoc
abstract mixin class $ProjectMembersLoadedCopyWith<$Res>
    implements $ProjectMembersStateCopyWith<$Res> {
  factory $ProjectMembersLoadedCopyWith(ProjectMembersLoaded value,
          $Res Function(ProjectMembersLoaded) _then) =
      _$ProjectMembersLoadedCopyWithImpl;
  @useResult
  $Res call({List<ProjectMember> members});
}

/// @nodoc
class _$ProjectMembersLoadedCopyWithImpl<$Res>
    implements $ProjectMembersLoadedCopyWith<$Res> {
  _$ProjectMembersLoadedCopyWithImpl(this._self, this._then);

  final ProjectMembersLoaded _self;
  final $Res Function(ProjectMembersLoaded) _then;

  /// Create a copy of ProjectMembersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? members = null,
  }) {
    return _then(ProjectMembersLoaded(
      null == members
          ? _self._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ProjectMember>,
    ));
  }
}

/// @nodoc

class ProjectMembersFailureState implements ProjectMembersState {
  const ProjectMembersFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ProjectMembersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectMembersFailureStateCopyWith<ProjectMembersFailureState>
      get copyWith =>
          _$ProjectMembersFailureStateCopyWithImpl<ProjectMembersFailureState>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectMembersFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ProjectMembersState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ProjectMembersFailureStateCopyWith<$Res>
    implements $ProjectMembersStateCopyWith<$Res> {
  factory $ProjectMembersFailureStateCopyWith(ProjectMembersFailureState value,
          $Res Function(ProjectMembersFailureState) _then) =
      _$ProjectMembersFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ProjectMembersFailureStateCopyWithImpl<$Res>
    implements $ProjectMembersFailureStateCopyWith<$Res> {
  _$ProjectMembersFailureStateCopyWithImpl(this._self, this._then);

  final ProjectMembersFailureState _self;
  final $Res Function(ProjectMembersFailureState) _then;

  /// Create a copy of ProjectMembersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ProjectMembersFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ProjectMembersState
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
