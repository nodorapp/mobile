// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'organizations_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrganizationsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OrganizationsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OrganizationsListState()';
  }
}

/// @nodoc
class $OrganizationsListStateCopyWith<$Res> {
  $OrganizationsListStateCopyWith(
      OrganizationsListState _, $Res Function(OrganizationsListState) __);
}

/// Adds pattern-matching-related methods to [OrganizationsListState].
extension OrganizationsListStatePatterns on OrganizationsListState {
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
    TResult Function(OrganizationsListInitial value)? initial,
    TResult Function(OrganizationsListLoading value)? loading,
    TResult Function(OrganizationsListLoaded value)? loaded,
    TResult Function(OrganizationsListFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial() when initial != null:
        return initial(_that);
      case OrganizationsListLoading() when loading != null:
        return loading(_that);
      case OrganizationsListLoaded() when loaded != null:
        return loaded(_that);
      case OrganizationsListFailureState() when failure != null:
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
    required TResult Function(OrganizationsListInitial value) initial,
    required TResult Function(OrganizationsListLoading value) loading,
    required TResult Function(OrganizationsListLoaded value) loaded,
    required TResult Function(OrganizationsListFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial():
        return initial(_that);
      case OrganizationsListLoading():
        return loading(_that);
      case OrganizationsListLoaded():
        return loaded(_that);
      case OrganizationsListFailureState():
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
    TResult? Function(OrganizationsListInitial value)? initial,
    TResult? Function(OrganizationsListLoading value)? loading,
    TResult? Function(OrganizationsListLoaded value)? loaded,
    TResult? Function(OrganizationsListFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial() when initial != null:
        return initial(_that);
      case OrganizationsListLoading() when loading != null:
        return loading(_that);
      case OrganizationsListLoaded() when loaded != null:
        return loaded(_that);
      case OrganizationsListFailureState() when failure != null:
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
    TResult Function(List<OrganizationSummary> organizations)? loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial() when initial != null:
        return initial();
      case OrganizationsListLoading() when loading != null:
        return loading();
      case OrganizationsListLoaded() when loaded != null:
        return loaded(_that.organizations);
      case OrganizationsListFailureState() when failure != null:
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
    required TResult Function(List<OrganizationSummary> organizations) loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial():
        return initial();
      case OrganizationsListLoading():
        return loading();
      case OrganizationsListLoaded():
        return loaded(_that.organizations);
      case OrganizationsListFailureState():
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
    TResult? Function(List<OrganizationSummary> organizations)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case OrganizationsListInitial() when initial != null:
        return initial();
      case OrganizationsListLoading() when loading != null:
        return loading();
      case OrganizationsListLoaded() when loaded != null:
        return loaded(_that.organizations);
      case OrganizationsListFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class OrganizationsListInitial implements OrganizationsListState {
  const OrganizationsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OrganizationsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OrganizationsListState.initial()';
  }
}

/// @nodoc

class OrganizationsListLoading implements OrganizationsListState {
  const OrganizationsListLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OrganizationsListLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OrganizationsListState.loading()';
  }
}

/// @nodoc

class OrganizationsListLoaded implements OrganizationsListState {
  const OrganizationsListLoaded(final List<OrganizationSummary> organizations)
      : _organizations = organizations;

  final List<OrganizationSummary> _organizations;
  List<OrganizationSummary> get organizations {
    if (_organizations is EqualUnmodifiableListView) return _organizations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_organizations);
  }

  /// Create a copy of OrganizationsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrganizationsListLoadedCopyWith<OrganizationsListLoaded> get copyWith =>
      _$OrganizationsListLoadedCopyWithImpl<OrganizationsListLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrganizationsListLoaded &&
            const DeepCollectionEquality()
                .equals(other._organizations, _organizations));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_organizations));

  @override
  String toString() {
    return 'OrganizationsListState.loaded(organizations: $organizations)';
  }
}

/// @nodoc
abstract mixin class $OrganizationsListLoadedCopyWith<$Res>
    implements $OrganizationsListStateCopyWith<$Res> {
  factory $OrganizationsListLoadedCopyWith(OrganizationsListLoaded value,
          $Res Function(OrganizationsListLoaded) _then) =
      _$OrganizationsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<OrganizationSummary> organizations});
}

/// @nodoc
class _$OrganizationsListLoadedCopyWithImpl<$Res>
    implements $OrganizationsListLoadedCopyWith<$Res> {
  _$OrganizationsListLoadedCopyWithImpl(this._self, this._then);

  final OrganizationsListLoaded _self;
  final $Res Function(OrganizationsListLoaded) _then;

  /// Create a copy of OrganizationsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? organizations = null,
  }) {
    return _then(OrganizationsListLoaded(
      null == organizations
          ? _self._organizations
          : organizations // ignore: cast_nullable_to_non_nullable
              as List<OrganizationSummary>,
    ));
  }
}

/// @nodoc

class OrganizationsListFailureState implements OrganizationsListState {
  const OrganizationsListFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of OrganizationsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrganizationsListFailureStateCopyWith<OrganizationsListFailureState>
      get copyWith => _$OrganizationsListFailureStateCopyWithImpl<
          OrganizationsListFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrganizationsListFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'OrganizationsListState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $OrganizationsListFailureStateCopyWith<$Res>
    implements $OrganizationsListStateCopyWith<$Res> {
  factory $OrganizationsListFailureStateCopyWith(
          OrganizationsListFailureState value,
          $Res Function(OrganizationsListFailureState) _then) =
      _$OrganizationsListFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$OrganizationsListFailureStateCopyWithImpl<$Res>
    implements $OrganizationsListFailureStateCopyWith<$Res> {
  _$OrganizationsListFailureStateCopyWithImpl(this._self, this._then);

  final OrganizationsListFailureState _self;
  final $Res Function(OrganizationsListFailureState) _then;

  /// Create a copy of OrganizationsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(OrganizationsListFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of OrganizationsListState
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
