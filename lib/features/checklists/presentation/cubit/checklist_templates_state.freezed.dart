// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_templates_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistTemplatesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChecklistTemplatesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistTemplatesState()';
  }
}

/// @nodoc
class $ChecklistTemplatesStateCopyWith<$Res> {
  $ChecklistTemplatesStateCopyWith(
      ChecklistTemplatesState _, $Res Function(ChecklistTemplatesState) __);
}

/// Adds pattern-matching-related methods to [ChecklistTemplatesState].
extension ChecklistTemplatesStatePatterns on ChecklistTemplatesState {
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
    TResult Function(ChecklistTemplatesInitial value)? initial,
    TResult Function(ChecklistTemplatesLoading value)? loading,
    TResult Function(ChecklistTemplatesLoaded value)? loaded,
    TResult Function(ChecklistTemplatesFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial() when initial != null:
        return initial(_that);
      case ChecklistTemplatesLoading() when loading != null:
        return loading(_that);
      case ChecklistTemplatesLoaded() when loaded != null:
        return loaded(_that);
      case ChecklistTemplatesFailureState() when failure != null:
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
    required TResult Function(ChecklistTemplatesInitial value) initial,
    required TResult Function(ChecklistTemplatesLoading value) loading,
    required TResult Function(ChecklistTemplatesLoaded value) loaded,
    required TResult Function(ChecklistTemplatesFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial():
        return initial(_that);
      case ChecklistTemplatesLoading():
        return loading(_that);
      case ChecklistTemplatesLoaded():
        return loaded(_that);
      case ChecklistTemplatesFailureState():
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
    TResult? Function(ChecklistTemplatesInitial value)? initial,
    TResult? Function(ChecklistTemplatesLoading value)? loading,
    TResult? Function(ChecklistTemplatesLoaded value)? loaded,
    TResult? Function(ChecklistTemplatesFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial() when initial != null:
        return initial(_that);
      case ChecklistTemplatesLoading() when loading != null:
        return loading(_that);
      case ChecklistTemplatesLoaded() when loaded != null:
        return loaded(_that);
      case ChecklistTemplatesFailureState() when failure != null:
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
    TResult Function(List<ChecklistTemplateSummary> templates)? loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial() when initial != null:
        return initial();
      case ChecklistTemplatesLoading() when loading != null:
        return loading();
      case ChecklistTemplatesLoaded() when loaded != null:
        return loaded(_that.templates);
      case ChecklistTemplatesFailureState() when failure != null:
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
    required TResult Function(List<ChecklistTemplateSummary> templates) loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial():
        return initial();
      case ChecklistTemplatesLoading():
        return loading();
      case ChecklistTemplatesLoaded():
        return loaded(_that.templates);
      case ChecklistTemplatesFailureState():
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
    TResult? Function(List<ChecklistTemplateSummary> templates)? loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChecklistTemplatesInitial() when initial != null:
        return initial();
      case ChecklistTemplatesLoading() when loading != null:
        return loading();
      case ChecklistTemplatesLoaded() when loaded != null:
        return loaded(_that.templates);
      case ChecklistTemplatesFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChecklistTemplatesInitial implements ChecklistTemplatesState {
  const ChecklistTemplatesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistTemplatesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistTemplatesState.initial()';
  }
}

/// @nodoc

class ChecklistTemplatesLoading implements ChecklistTemplatesState {
  const ChecklistTemplatesLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistTemplatesLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChecklistTemplatesState.loading()';
  }
}

/// @nodoc

class ChecklistTemplatesLoaded implements ChecklistTemplatesState {
  const ChecklistTemplatesLoaded(final List<ChecklistTemplateSummary> templates)
      : _templates = templates;

  final List<ChecklistTemplateSummary> _templates;
  List<ChecklistTemplateSummary> get templates {
    if (_templates is EqualUnmodifiableListView) return _templates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_templates);
  }

  /// Create a copy of ChecklistTemplatesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistTemplatesLoadedCopyWith<ChecklistTemplatesLoaded> get copyWith =>
      _$ChecklistTemplatesLoadedCopyWithImpl<ChecklistTemplatesLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistTemplatesLoaded &&
            const DeepCollectionEquality()
                .equals(other._templates, _templates));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_templates));

  @override
  String toString() {
    return 'ChecklistTemplatesState.loaded(templates: $templates)';
  }
}

/// @nodoc
abstract mixin class $ChecklistTemplatesLoadedCopyWith<$Res>
    implements $ChecklistTemplatesStateCopyWith<$Res> {
  factory $ChecklistTemplatesLoadedCopyWith(ChecklistTemplatesLoaded value,
          $Res Function(ChecklistTemplatesLoaded) _then) =
      _$ChecklistTemplatesLoadedCopyWithImpl;
  @useResult
  $Res call({List<ChecklistTemplateSummary> templates});
}

/// @nodoc
class _$ChecklistTemplatesLoadedCopyWithImpl<$Res>
    implements $ChecklistTemplatesLoadedCopyWith<$Res> {
  _$ChecklistTemplatesLoadedCopyWithImpl(this._self, this._then);

  final ChecklistTemplatesLoaded _self;
  final $Res Function(ChecklistTemplatesLoaded) _then;

  /// Create a copy of ChecklistTemplatesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? templates = null,
  }) {
    return _then(ChecklistTemplatesLoaded(
      null == templates
          ? _self._templates
          : templates // ignore: cast_nullable_to_non_nullable
              as List<ChecklistTemplateSummary>,
    ));
  }
}

/// @nodoc

class ChecklistTemplatesFailureState implements ChecklistTemplatesState {
  const ChecklistTemplatesFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ChecklistTemplatesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistTemplatesFailureStateCopyWith<ChecklistTemplatesFailureState>
      get copyWith => _$ChecklistTemplatesFailureStateCopyWithImpl<
          ChecklistTemplatesFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistTemplatesFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ChecklistTemplatesState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ChecklistTemplatesFailureStateCopyWith<$Res>
    implements $ChecklistTemplatesStateCopyWith<$Res> {
  factory $ChecklistTemplatesFailureStateCopyWith(
          ChecklistTemplatesFailureState value,
          $Res Function(ChecklistTemplatesFailureState) _then) =
      _$ChecklistTemplatesFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ChecklistTemplatesFailureStateCopyWithImpl<$Res>
    implements $ChecklistTemplatesFailureStateCopyWith<$Res> {
  _$ChecklistTemplatesFailureStateCopyWithImpl(this._self, this._then);

  final ChecklistTemplatesFailureState _self;
  final $Res Function(ChecklistTemplatesFailureState) _then;

  /// Create a copy of ChecklistTemplatesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ChecklistTemplatesFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ChecklistTemplatesState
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
