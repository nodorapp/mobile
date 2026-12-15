// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_org_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveOrgState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ActiveOrgState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActiveOrgState()';
  }
}

/// @nodoc
class $ActiveOrgStateCopyWith<$Res> {
  $ActiveOrgStateCopyWith(ActiveOrgState _, $Res Function(ActiveOrgState) __);
}

/// Adds pattern-matching-related methods to [ActiveOrgState].
extension ActiveOrgStatePatterns on ActiveOrgState {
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
    TResult Function(ActiveOrgInitial value)? initial,
    TResult Function(ActiveOrgLoading value)? loading,
    TResult Function(ActiveOrgLoaded value)? loaded,
    TResult Function(ActiveOrgFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial() when initial != null:
        return initial(_that);
      case ActiveOrgLoading() when loading != null:
        return loading(_that);
      case ActiveOrgLoaded() when loaded != null:
        return loaded(_that);
      case ActiveOrgFailureState() when failure != null:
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
    required TResult Function(ActiveOrgInitial value) initial,
    required TResult Function(ActiveOrgLoading value) loading,
    required TResult Function(ActiveOrgLoaded value) loaded,
    required TResult Function(ActiveOrgFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial():
        return initial(_that);
      case ActiveOrgLoading():
        return loading(_that);
      case ActiveOrgLoaded():
        return loaded(_that);
      case ActiveOrgFailureState():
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
    TResult? Function(ActiveOrgInitial value)? initial,
    TResult? Function(ActiveOrgLoading value)? loading,
    TResult? Function(ActiveOrgLoaded value)? loaded,
    TResult? Function(ActiveOrgFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial() when initial != null:
        return initial(_that);
      case ActiveOrgLoading() when loading != null:
        return loading(_that);
      case ActiveOrgLoaded() when loaded != null:
        return loaded(_that);
      case ActiveOrgFailureState() when failure != null:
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
    TResult Function(String? organizationId)? loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial() when initial != null:
        return initial();
      case ActiveOrgLoading() when loading != null:
        return loading();
      case ActiveOrgLoaded() when loaded != null:
        return loaded(_that.organizationId);
      case ActiveOrgFailureState() when failure != null:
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
    required TResult Function(String? organizationId) loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial():
        return initial();
      case ActiveOrgLoading():
        return loading();
      case ActiveOrgLoaded():
        return loaded(_that.organizationId);
      case ActiveOrgFailureState():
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
    TResult? Function(String? organizationId)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ActiveOrgInitial() when initial != null:
        return initial();
      case ActiveOrgLoading() when loading != null:
        return loading();
      case ActiveOrgLoaded() when loaded != null:
        return loaded(_that.organizationId);
      case ActiveOrgFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ActiveOrgInitial implements ActiveOrgState {
  const ActiveOrgInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ActiveOrgInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActiveOrgState.initial()';
  }
}

/// @nodoc

class ActiveOrgLoading implements ActiveOrgState {
  const ActiveOrgLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ActiveOrgLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActiveOrgState.loading()';
  }
}

/// @nodoc

class ActiveOrgLoaded implements ActiveOrgState {
  const ActiveOrgLoaded(this.organizationId);

  final String? organizationId;

  /// Create a copy of ActiveOrgState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActiveOrgLoadedCopyWith<ActiveOrgLoaded> get copyWith =>
      _$ActiveOrgLoadedCopyWithImpl<ActiveOrgLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActiveOrgLoaded &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, organizationId);

  @override
  String toString() {
    return 'ActiveOrgState.loaded(organizationId: $organizationId)';
  }
}

/// @nodoc
abstract mixin class $ActiveOrgLoadedCopyWith<$Res>
    implements $ActiveOrgStateCopyWith<$Res> {
  factory $ActiveOrgLoadedCopyWith(
          ActiveOrgLoaded value, $Res Function(ActiveOrgLoaded) _then) =
      _$ActiveOrgLoadedCopyWithImpl;
  @useResult
  $Res call({String? organizationId});
}

/// @nodoc
class _$ActiveOrgLoadedCopyWithImpl<$Res>
    implements $ActiveOrgLoadedCopyWith<$Res> {
  _$ActiveOrgLoadedCopyWithImpl(this._self, this._then);

  final ActiveOrgLoaded _self;
  final $Res Function(ActiveOrgLoaded) _then;

  /// Create a copy of ActiveOrgState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? organizationId = freezed,
  }) {
    return _then(ActiveOrgLoaded(
      freezed == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ActiveOrgFailureState implements ActiveOrgState {
  const ActiveOrgFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ActiveOrgState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActiveOrgFailureStateCopyWith<ActiveOrgFailureState> get copyWith =>
      _$ActiveOrgFailureStateCopyWithImpl<ActiveOrgFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActiveOrgFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ActiveOrgState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ActiveOrgFailureStateCopyWith<$Res>
    implements $ActiveOrgStateCopyWith<$Res> {
  factory $ActiveOrgFailureStateCopyWith(ActiveOrgFailureState value,
          $Res Function(ActiveOrgFailureState) _then) =
      _$ActiveOrgFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ActiveOrgFailureStateCopyWithImpl<$Res>
    implements $ActiveOrgFailureStateCopyWith<$Res> {
  _$ActiveOrgFailureStateCopyWithImpl(this._self, this._then);

  final ActiveOrgFailureState _self;
  final $Res Function(ActiveOrgFailureState) _then;

  /// Create a copy of ActiveOrgState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ActiveOrgFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ActiveOrgState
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
