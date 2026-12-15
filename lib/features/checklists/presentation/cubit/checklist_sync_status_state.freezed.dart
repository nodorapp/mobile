// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_sync_status_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistSyncStatusState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistSyncStatusState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistSyncStatusState()';
  }
}

/// @nodoc
class $ChecklistSyncStatusStateCopyWith<$Res> {
  $ChecklistSyncStatusStateCopyWith(
      ChecklistSyncStatusState _, $Res Function(ChecklistSyncStatusState) __);
}

/// Adds pattern-matching-related methods to [ChecklistSyncStatusState].
extension ChecklistSyncStatusStatePatterns on ChecklistSyncStatusState {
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
    TResult Function(ChecklistSyncStatusInitial value)? initial,
    TResult Function(ChecklistSyncStatusValue value)? value,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial() when initial != null:
        return initial(_that);
      case ChecklistSyncStatusValue() when value != null:
        return value(_that);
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
    required TResult Function(ChecklistSyncStatusInitial value) initial,
    required TResult Function(ChecklistSyncStatusValue value) value,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial():
        return initial(_that);
      case ChecklistSyncStatusValue():
        return value(_that);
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
    TResult? Function(ChecklistSyncStatusInitial value)? initial,
    TResult? Function(ChecklistSyncStatusValue value)? value,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial() when initial != null:
        return initial(_that);
      case ChecklistSyncStatusValue() when value != null:
        return value(_that);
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
    TResult Function(String? errorMessage)? value,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial() when initial != null:
        return initial();
      case ChecklistSyncStatusValue() when value != null:
        return value(_that.errorMessage);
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
    required TResult Function(String? errorMessage) value,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial():
        return initial();
      case ChecklistSyncStatusValue():
        return value(_that.errorMessage);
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
    TResult? Function(String? errorMessage)? value,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistSyncStatusInitial() when initial != null:
        return initial();
      case ChecklistSyncStatusValue() when value != null:
        return value(_that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChecklistSyncStatusInitial implements ChecklistSyncStatusState {
  const ChecklistSyncStatusInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistSyncStatusInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistSyncStatusState.initial()';
  }
}

/// @nodoc

class ChecklistSyncStatusValue implements ChecklistSyncStatusState {
  const ChecklistSyncStatusValue(this.errorMessage);

  final String? errorMessage;

  /// Create a copy of ChecklistSyncStatusState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistSyncStatusValueCopyWith<ChecklistSyncStatusValue> get copyWith =>
      _$ChecklistSyncStatusValueCopyWithImpl<ChecklistSyncStatusValue>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistSyncStatusValue &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  @override
  String toString() {
    return 'ChecklistSyncStatusState.value(errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $ChecklistSyncStatusValueCopyWith<$Res>
    implements $ChecklistSyncStatusStateCopyWith<$Res> {
  factory $ChecklistSyncStatusValueCopyWith(ChecklistSyncStatusValue value,
          $Res Function(ChecklistSyncStatusValue) _then) =
      _$ChecklistSyncStatusValueCopyWithImpl;
  @useResult
  $Res call({String? errorMessage});
}

/// @nodoc
class _$ChecklistSyncStatusValueCopyWithImpl<$Res>
    implements $ChecklistSyncStatusValueCopyWith<$Res> {
  _$ChecklistSyncStatusValueCopyWithImpl(this._self, this._then);

  final ChecklistSyncStatusValue _self;
  final $Res Function(ChecklistSyncStatusValue) _then;

  /// Create a copy of ChecklistSyncStatusState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? errorMessage = freezed,
  }) {
    return _then(ChecklistSyncStatusValue(
      freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
