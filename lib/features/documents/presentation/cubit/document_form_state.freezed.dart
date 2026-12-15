// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentFormState()';
  }
}

/// @nodoc
class $DocumentFormStateCopyWith<$Res> {
  $DocumentFormStateCopyWith(
      DocumentFormState _, $Res Function(DocumentFormState) __);
}

/// Adds pattern-matching-related methods to [DocumentFormState].
extension DocumentFormStatePatterns on DocumentFormState {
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
    TResult Function(DocumentFormInitial value)? initial,
    TResult Function(DocumentFormSubmitting value)? submitting,
    TResult Function(DocumentFormSuccess value)? success,
    TResult Function(DocumentFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial() when initial != null:
        return initial(_that);
      case DocumentFormSubmitting() when submitting != null:
        return submitting(_that);
      case DocumentFormSuccess() when success != null:
        return success(_that);
      case DocumentFormFailureState() when failure != null:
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
    required TResult Function(DocumentFormInitial value) initial,
    required TResult Function(DocumentFormSubmitting value) submitting,
    required TResult Function(DocumentFormSuccess value) success,
    required TResult Function(DocumentFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial():
        return initial(_that);
      case DocumentFormSubmitting():
        return submitting(_that);
      case DocumentFormSuccess():
        return success(_that);
      case DocumentFormFailureState():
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
    TResult? Function(DocumentFormInitial value)? initial,
    TResult? Function(DocumentFormSubmitting value)? submitting,
    TResult? Function(DocumentFormSuccess value)? success,
    TResult? Function(DocumentFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial() when initial != null:
        return initial(_that);
      case DocumentFormSubmitting() when submitting != null:
        return submitting(_that);
      case DocumentFormSuccess() when success != null:
        return success(_that);
      case DocumentFormFailureState() when failure != null:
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
    TResult Function()? submitting,
    TResult Function()? success,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial() when initial != null:
        return initial();
      case DocumentFormSubmitting() when submitting != null:
        return submitting();
      case DocumentFormSuccess() when success != null:
        return success();
      case DocumentFormFailureState() when failure != null:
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
    required TResult Function() submitting,
    required TResult Function() success,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial():
        return initial();
      case DocumentFormSubmitting():
        return submitting();
      case DocumentFormSuccess():
        return success();
      case DocumentFormFailureState():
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
    TResult? Function()? submitting,
    TResult? Function()? success,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentFormInitial() when initial != null:
        return initial();
      case DocumentFormSubmitting() when submitting != null:
        return submitting();
      case DocumentFormSuccess() when success != null:
        return success();
      case DocumentFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class DocumentFormInitial implements DocumentFormState {
  const DocumentFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentFormState.initial()';
  }
}

/// @nodoc

class DocumentFormSubmitting implements DocumentFormState {
  const DocumentFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentFormState.submitting()';
  }
}

/// @nodoc

class DocumentFormSuccess implements DocumentFormState {
  const DocumentFormSuccess();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentFormSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentFormState.success()';
  }
}

/// @nodoc

class DocumentFormFailureState implements DocumentFormState {
  const DocumentFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of DocumentFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DocumentFormFailureStateCopyWith<DocumentFormFailureState> get copyWith =>
      _$DocumentFormFailureStateCopyWithImpl<DocumentFormFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DocumentFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'DocumentFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $DocumentFormFailureStateCopyWith<$Res>
    implements $DocumentFormStateCopyWith<$Res> {
  factory $DocumentFormFailureStateCopyWith(DocumentFormFailureState value,
          $Res Function(DocumentFormFailureState) _then) =
      _$DocumentFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$DocumentFormFailureStateCopyWithImpl<$Res>
    implements $DocumentFormFailureStateCopyWith<$Res> {
  _$DocumentFormFailureStateCopyWithImpl(this._self, this._then);

  final DocumentFormFailureState _self;
  final $Res Function(DocumentFormFailureState) _then;

  /// Create a copy of DocumentFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(DocumentFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of DocumentFormState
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
