// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_participant_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinuteParticipantPickerState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantPickerState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteParticipantPickerState()';
  }
}

/// @nodoc
class $MinuteParticipantPickerStateCopyWith<$Res> {
  $MinuteParticipantPickerStateCopyWith(MinuteParticipantPickerState _,
      $Res Function(MinuteParticipantPickerState) __);
}

/// Adds pattern-matching-related methods to [MinuteParticipantPickerState].
extension MinuteParticipantPickerStatePatterns on MinuteParticipantPickerState {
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
    TResult Function(MinuteParticipantPickerInitial value)? initial,
    TResult Function(MinuteParticipantPickerLoading value)? loading,
    TResult Function(MinuteParticipantPickerLoaded value)? loaded,
    TResult Function(MinuteParticipantPickerFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MinuteParticipantPickerInitial() when initial != null:
        return initial(_that);
      case MinuteParticipantPickerLoading() when loading != null:
        return loading(_that);
      case MinuteParticipantPickerLoaded() when loaded != null:
        return loaded(_that);
      case MinuteParticipantPickerFailureState() when failure != null:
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
    required TResult Function(MinuteParticipantPickerInitial value) initial,
    required TResult Function(MinuteParticipantPickerLoading value) loading,
    required TResult Function(MinuteParticipantPickerLoaded value) loaded,
    required TResult Function(MinuteParticipantPickerFailureState value)
        failure,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteParticipantPickerInitial():
        return initial(_that);
      case MinuteParticipantPickerLoading():
        return loading(_that);
      case MinuteParticipantPickerLoaded():
        return loaded(_that);
      case MinuteParticipantPickerFailureState():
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
    TResult? Function(MinuteParticipantPickerInitial value)? initial,
    TResult? Function(MinuteParticipantPickerLoading value)? loading,
    TResult? Function(MinuteParticipantPickerLoaded value)? loaded,
    TResult? Function(MinuteParticipantPickerFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteParticipantPickerInitial() when initial != null:
        return initial(_that);
      case MinuteParticipantPickerLoading() when loading != null:
        return loading(_that);
      case MinuteParticipantPickerLoaded() when loaded != null:
        return loaded(_that);
      case MinuteParticipantPickerFailureState() when failure != null:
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
      case MinuteParticipantPickerInitial() when initial != null:
        return initial();
      case MinuteParticipantPickerLoading() when loading != null:
        return loading();
      case MinuteParticipantPickerLoaded() when loaded != null:
        return loaded(_that.members);
      case MinuteParticipantPickerFailureState() when failure != null:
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
      case MinuteParticipantPickerInitial():
        return initial();
      case MinuteParticipantPickerLoading():
        return loading();
      case MinuteParticipantPickerLoaded():
        return loaded(_that.members);
      case MinuteParticipantPickerFailureState():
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
    TResult? Function()? loading,
    TResult? Function(List<ProjectMember> members)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case MinuteParticipantPickerInitial() when initial != null:
        return initial();
      case MinuteParticipantPickerLoading() when loading != null:
        return loading();
      case MinuteParticipantPickerLoaded() when loaded != null:
        return loaded(_that.members);
      case MinuteParticipantPickerFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class MinuteParticipantPickerInitial implements MinuteParticipantPickerState {
  const MinuteParticipantPickerInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantPickerInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteParticipantPickerState.initial()';
  }
}

/// @nodoc

class MinuteParticipantPickerLoading implements MinuteParticipantPickerState {
  const MinuteParticipantPickerLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantPickerLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MinuteParticipantPickerState.loading()';
  }
}

/// @nodoc

class MinuteParticipantPickerLoaded implements MinuteParticipantPickerState {
  const MinuteParticipantPickerLoaded(final List<ProjectMember> members)
      : _members = members;

  final List<ProjectMember> _members;
  List<ProjectMember> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  /// Create a copy of MinuteParticipantPickerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteParticipantPickerLoadedCopyWith<MinuteParticipantPickerLoaded>
      get copyWith => _$MinuteParticipantPickerLoadedCopyWithImpl<
          MinuteParticipantPickerLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantPickerLoaded &&
            const DeepCollectionEquality().equals(other._members, _members));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_members));

  @override
  String toString() {
    return 'MinuteParticipantPickerState.loaded(members: $members)';
  }
}

/// @nodoc
abstract mixin class $MinuteParticipantPickerLoadedCopyWith<$Res>
    implements $MinuteParticipantPickerStateCopyWith<$Res> {
  factory $MinuteParticipantPickerLoadedCopyWith(
          MinuteParticipantPickerLoaded value,
          $Res Function(MinuteParticipantPickerLoaded) _then) =
      _$MinuteParticipantPickerLoadedCopyWithImpl;
  @useResult
  $Res call({List<ProjectMember> members});
}

/// @nodoc
class _$MinuteParticipantPickerLoadedCopyWithImpl<$Res>
    implements $MinuteParticipantPickerLoadedCopyWith<$Res> {
  _$MinuteParticipantPickerLoadedCopyWithImpl(this._self, this._then);

  final MinuteParticipantPickerLoaded _self;
  final $Res Function(MinuteParticipantPickerLoaded) _then;

  /// Create a copy of MinuteParticipantPickerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? members = null,
  }) {
    return _then(MinuteParticipantPickerLoaded(
      null == members
          ? _self._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ProjectMember>,
    ));
  }
}

/// @nodoc

class MinuteParticipantPickerFailureState
    implements MinuteParticipantPickerState {
  const MinuteParticipantPickerFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of MinuteParticipantPickerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteParticipantPickerFailureStateCopyWith<
          MinuteParticipantPickerFailureState>
      get copyWith => _$MinuteParticipantPickerFailureStateCopyWithImpl<
          MinuteParticipantPickerFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantPickerFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'MinuteParticipantPickerState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $MinuteParticipantPickerFailureStateCopyWith<$Res>
    implements $MinuteParticipantPickerStateCopyWith<$Res> {
  factory $MinuteParticipantPickerFailureStateCopyWith(
          MinuteParticipantPickerFailureState value,
          $Res Function(MinuteParticipantPickerFailureState) _then) =
      _$MinuteParticipantPickerFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$MinuteParticipantPickerFailureStateCopyWithImpl<$Res>
    implements $MinuteParticipantPickerFailureStateCopyWith<$Res> {
  _$MinuteParticipantPickerFailureStateCopyWithImpl(this._self, this._then);

  final MinuteParticipantPickerFailureState _self;
  final $Res Function(MinuteParticipantPickerFailureState) _then;

  /// Create a copy of MinuteParticipantPickerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(MinuteParticipantPickerFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of MinuteParticipantPickerState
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
