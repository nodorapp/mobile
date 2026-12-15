// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectsListState()';
  }
}

/// @nodoc
class $ProjectsListStateCopyWith<$Res> {
  $ProjectsListStateCopyWith(
      ProjectsListState _, $Res Function(ProjectsListState) __);
}

/// Adds pattern-matching-related methods to [ProjectsListState].
extension ProjectsListStatePatterns on ProjectsListState {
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
    TResult Function(ProjectsListInitial value)? initial,
    TResult Function(ProjectsListLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial() when initial != null:
        return initial(_that);
      case ProjectsListLoaded() when loaded != null:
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
    required TResult Function(ProjectsListInitial value) initial,
    required TResult Function(ProjectsListLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial():
        return initial(_that);
      case ProjectsListLoaded():
        return loaded(_that);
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
    TResult? Function(ProjectsListInitial value)? initial,
    TResult? Function(ProjectsListLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial() when initial != null:
        return initial(_that);
      case ProjectsListLoaded() when loaded != null:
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
    TResult Function(List<Project> projects)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial() when initial != null:
        return initial();
      case ProjectsListLoaded() when loaded != null:
        return loaded(_that.projects);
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
    required TResult Function(List<Project> projects) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial():
        return initial();
      case ProjectsListLoaded():
        return loaded(_that.projects);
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
    TResult? Function(List<Project> projects)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ProjectsListInitial() when initial != null:
        return initial();
      case ProjectsListLoaded() when loaded != null:
        return loaded(_that.projects);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ProjectsListInitial implements ProjectsListState {
  const ProjectsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProjectsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProjectsListState.initial()';
  }
}

/// @nodoc

class ProjectsListLoaded implements ProjectsListState {
  const ProjectsListLoaded(final List<Project> projects) : _projects = projects;

  final List<Project> _projects;
  List<Project> get projects {
    if (_projects is EqualUnmodifiableListView) return _projects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_projects);
  }

  /// Create a copy of ProjectsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectsListLoadedCopyWith<ProjectsListLoaded> get copyWith =>
      _$ProjectsListLoadedCopyWithImpl<ProjectsListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectsListLoaded &&
            const DeepCollectionEquality().equals(other._projects, _projects));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_projects));

  @override
  String toString() {
    return 'ProjectsListState.loaded(projects: $projects)';
  }
}

/// @nodoc
abstract mixin class $ProjectsListLoadedCopyWith<$Res>
    implements $ProjectsListStateCopyWith<$Res> {
  factory $ProjectsListLoadedCopyWith(
          ProjectsListLoaded value, $Res Function(ProjectsListLoaded) _then) =
      _$ProjectsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Project> projects});
}

/// @nodoc
class _$ProjectsListLoadedCopyWithImpl<$Res>
    implements $ProjectsListLoadedCopyWith<$Res> {
  _$ProjectsListLoadedCopyWithImpl(this._self, this._then);

  final ProjectsListLoaded _self;
  final $Res Function(ProjectsListLoaded) _then;

  /// Create a copy of ProjectsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? projects = null,
  }) {
    return _then(ProjectsListLoaded(
      null == projects
          ? _self._projects
          : projects // ignore: cast_nullable_to_non_nullable
              as List<Project>,
    ));
  }
}

// dart format on
