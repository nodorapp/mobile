// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckoutState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckoutState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckoutState()';
  }
}

/// @nodoc
class $CheckoutStateCopyWith<$Res> {
  $CheckoutStateCopyWith(CheckoutState _, $Res Function(CheckoutState) __);
}

/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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
    TResult Function(CheckoutInitial value)? initial,
    TResult Function(CheckoutSubmitting value)? submitting,
    TResult Function(CheckoutSuccess value)? success,
    TResult Function(CheckoutFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial() when initial != null:
        return initial(_that);
      case CheckoutSubmitting() when submitting != null:
        return submitting(_that);
      case CheckoutSuccess() when success != null:
        return success(_that);
      case CheckoutFailureState() when failure != null:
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
    required TResult Function(CheckoutInitial value) initial,
    required TResult Function(CheckoutSubmitting value) submitting,
    required TResult Function(CheckoutSuccess value) success,
    required TResult Function(CheckoutFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial():
        return initial(_that);
      case CheckoutSubmitting():
        return submitting(_that);
      case CheckoutSuccess():
        return success(_that);
      case CheckoutFailureState():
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
    TResult? Function(CheckoutInitial value)? initial,
    TResult? Function(CheckoutSubmitting value)? submitting,
    TResult? Function(CheckoutSuccess value)? success,
    TResult? Function(CheckoutFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial() when initial != null:
        return initial(_that);
      case CheckoutSubmitting() when submitting != null:
        return submitting(_that);
      case CheckoutSuccess() when success != null:
        return success(_that);
      case CheckoutFailureState() when failure != null:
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
    TResult Function(String checkoutUrl)? success,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial() when initial != null:
        return initial();
      case CheckoutSubmitting() when submitting != null:
        return submitting();
      case CheckoutSuccess() when success != null:
        return success(_that.checkoutUrl);
      case CheckoutFailureState() when failure != null:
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
    required TResult Function(String checkoutUrl) success,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial():
        return initial();
      case CheckoutSubmitting():
        return submitting();
      case CheckoutSuccess():
        return success(_that.checkoutUrl);
      case CheckoutFailureState():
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
    TResult? Function(String checkoutUrl)? success,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case CheckoutInitial() when initial != null:
        return initial();
      case CheckoutSubmitting() when submitting != null:
        return submitting();
      case CheckoutSuccess() when success != null:
        return success(_that.checkoutUrl);
      case CheckoutFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CheckoutInitial implements CheckoutState {
  const CheckoutInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckoutInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckoutState.initial()';
  }
}

/// @nodoc

class CheckoutSubmitting implements CheckoutState {
  const CheckoutSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckoutSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckoutState.submitting()';
  }
}

/// @nodoc

class CheckoutSuccess implements CheckoutState {
  const CheckoutSuccess(this.checkoutUrl);

  final String checkoutUrl;

  /// Create a copy of CheckoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckoutSuccessCopyWith<CheckoutSuccess> get copyWith =>
      _$CheckoutSuccessCopyWithImpl<CheckoutSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckoutSuccess &&
            (identical(other.checkoutUrl, checkoutUrl) ||
                other.checkoutUrl == checkoutUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, checkoutUrl);

  @override
  String toString() {
    return 'CheckoutState.success(checkoutUrl: $checkoutUrl)';
  }
}

/// @nodoc
abstract mixin class $CheckoutSuccessCopyWith<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  factory $CheckoutSuccessCopyWith(
          CheckoutSuccess value, $Res Function(CheckoutSuccess) _then) =
      _$CheckoutSuccessCopyWithImpl;
  @useResult
  $Res call({String checkoutUrl});
}

/// @nodoc
class _$CheckoutSuccessCopyWithImpl<$Res>
    implements $CheckoutSuccessCopyWith<$Res> {
  _$CheckoutSuccessCopyWithImpl(this._self, this._then);

  final CheckoutSuccess _self;
  final $Res Function(CheckoutSuccess) _then;

  /// Create a copy of CheckoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? checkoutUrl = null,
  }) {
    return _then(CheckoutSuccess(
      null == checkoutUrl
          ? _self.checkoutUrl
          : checkoutUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CheckoutFailureState implements CheckoutState {
  const CheckoutFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of CheckoutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckoutFailureStateCopyWith<CheckoutFailureState> get copyWith =>
      _$CheckoutFailureStateCopyWithImpl<CheckoutFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckoutFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'CheckoutState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $CheckoutFailureStateCopyWith<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  factory $CheckoutFailureStateCopyWith(CheckoutFailureState value,
          $Res Function(CheckoutFailureState) _then) =
      _$CheckoutFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$CheckoutFailureStateCopyWithImpl<$Res>
    implements $CheckoutFailureStateCopyWith<$Res> {
  _$CheckoutFailureStateCopyWithImpl(this._self, this._then);

  final CheckoutFailureState _self;
  final $Res Function(CheckoutFailureState) _then;

  /// Create a copy of CheckoutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(CheckoutFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of CheckoutState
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
