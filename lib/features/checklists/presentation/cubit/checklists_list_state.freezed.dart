// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklists_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistsListState()';
  }
}

/// @nodoc
class $ChecklistsListStateCopyWith<$Res> {
  $ChecklistsListStateCopyWith(
      ChecklistsListState _, $Res Function(ChecklistsListState) __);
}

/// Adds pattern-matching-related methods to [ChecklistsListState].
extension ChecklistsListStatePatterns on ChecklistsListState {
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
    TResult Function(ChecklistsListInitial value)? initial,
    TResult Function(ChecklistsListLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial() when initial != null:
        return initial(_that);
      case ChecklistsListLoaded() when loaded != null:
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
    required TResult Function(ChecklistsListInitial value) initial,
    required TResult Function(ChecklistsListLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial():
        return initial(_that);
      case ChecklistsListLoaded():
        return loaded(_that);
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
    TResult? Function(ChecklistsListInitial value)? initial,
    TResult? Function(ChecklistsListLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial() when initial != null:
        return initial(_that);
      case ChecklistsListLoaded() when loaded != null:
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
    TResult Function(List<Checklist> checklists)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial() when initial != null:
        return initial();
      case ChecklistsListLoaded() when loaded != null:
        return loaded(_that.checklists);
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
    required TResult Function(List<Checklist> checklists) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial():
        return initial();
      case ChecklistsListLoaded():
        return loaded(_that.checklists);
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
    TResult? Function(List<Checklist> checklists)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistsListInitial() when initial != null:
        return initial();
      case ChecklistsListLoaded() when loaded != null:
        return loaded(_that.checklists);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChecklistsListInitial implements ChecklistsListState {
  const ChecklistsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistsListState.initial()';
  }
}

/// @nodoc

class ChecklistsListLoaded implements ChecklistsListState {
  const ChecklistsListLoaded(final List<Checklist> checklists)
      : _checklists = checklists;

  final List<Checklist> _checklists;
  List<Checklist> get checklists {
    if (_checklists is EqualUnmodifiableListView) return _checklists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_checklists);
  }

  /// Create a copy of ChecklistsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistsListLoadedCopyWith<ChecklistsListLoaded> get copyWith =>
      _$ChecklistsListLoadedCopyWithImpl<ChecklistsListLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistsListLoaded &&
            const DeepCollectionEquality()
                .equals(other._checklists, _checklists));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_checklists));

  @override
  String toString() {
    return 'ChecklistsListState.loaded(checklists: $checklists)';
  }
}

/// @nodoc
abstract mixin class $ChecklistsListLoadedCopyWith<$Res>
    implements $ChecklistsListStateCopyWith<$Res> {
  factory $ChecklistsListLoadedCopyWith(ChecklistsListLoaded value,
          $Res Function(ChecklistsListLoaded) _then) =
      _$ChecklistsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Checklist> checklists});
}

/// @nodoc
class _$ChecklistsListLoadedCopyWithImpl<$Res>
    implements $ChecklistsListLoadedCopyWith<$Res> {
  _$ChecklistsListLoadedCopyWithImpl(this._self, this._then);

  final ChecklistsListLoaded _self;
  final $Res Function(ChecklistsListLoaded) _then;

  /// Create a copy of ChecklistsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? checklists = null,
  }) {
    return _then(ChecklistsListLoaded(
      null == checklists
          ? _self._checklists
          : checklists // ignore: cast_nullable_to_non_nullable
              as List<Checklist>,
    ));
  }
}

// dart format on
