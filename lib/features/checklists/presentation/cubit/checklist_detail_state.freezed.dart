// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistDetailState()';
  }
}

/// @nodoc
class $ChecklistDetailStateCopyWith<$Res> {
  $ChecklistDetailStateCopyWith(
      ChecklistDetailState _, $Res Function(ChecklistDetailState) __);
}

/// Adds pattern-matching-related methods to [ChecklistDetailState].
extension ChecklistDetailStatePatterns on ChecklistDetailState {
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
    TResult Function(ChecklistDetailInitial value)? initial,
    TResult Function(ChecklistDetailLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial() when initial != null:
        return initial(_that);
      case ChecklistDetailLoaded() when loaded != null:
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
    required TResult Function(ChecklistDetailInitial value) initial,
    required TResult Function(ChecklistDetailLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial():
        return initial(_that);
      case ChecklistDetailLoaded():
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
    TResult? Function(ChecklistDetailInitial value)? initial,
    TResult? Function(ChecklistDetailLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial() when initial != null:
        return initial(_that);
      case ChecklistDetailLoaded() when loaded != null:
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
    TResult Function(List<ChecklistItem> items)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial() when initial != null:
        return initial();
      case ChecklistDetailLoaded() when loaded != null:
        return loaded(_that.items);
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
    required TResult Function(List<ChecklistItem> items) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial():
        return initial();
      case ChecklistDetailLoaded():
        return loaded(_that.items);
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
    TResult? Function(List<ChecklistItem> items)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistDetailInitial() when initial != null:
        return initial();
      case ChecklistDetailLoaded() when loaded != null:
        return loaded(_that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChecklistDetailInitial implements ChecklistDetailState {
  const ChecklistDetailInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistDetailInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistDetailState.initial()';
  }
}

/// @nodoc

class ChecklistDetailLoaded implements ChecklistDetailState {
  const ChecklistDetailLoaded(final List<ChecklistItem> items) : _items = items;

  final List<ChecklistItem> _items;
  List<ChecklistItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of ChecklistDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistDetailLoadedCopyWith<ChecklistDetailLoaded> get copyWith =>
      _$ChecklistDetailLoadedCopyWithImpl<ChecklistDetailLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistDetailLoaded &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'ChecklistDetailState.loaded(items: $items)';
  }
}

/// @nodoc
abstract mixin class $ChecklistDetailLoadedCopyWith<$Res>
    implements $ChecklistDetailStateCopyWith<$Res> {
  factory $ChecklistDetailLoadedCopyWith(ChecklistDetailLoaded value,
          $Res Function(ChecklistDetailLoaded) _then) =
      _$ChecklistDetailLoadedCopyWithImpl;
  @useResult
  $Res call({List<ChecklistItem> items});
}

/// @nodoc
class _$ChecklistDetailLoadedCopyWithImpl<$Res>
    implements $ChecklistDetailLoadedCopyWith<$Res> {
  _$ChecklistDetailLoadedCopyWithImpl(this._self, this._then);

  final ChecklistDetailLoaded _self;
  final $Res Function(ChecklistDetailLoaded) _then;

  /// Create a copy of ChecklistDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(ChecklistDetailLoaded(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ChecklistItem>,
    ));
  }
}

// dart format on
