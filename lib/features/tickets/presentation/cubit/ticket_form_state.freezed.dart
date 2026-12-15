// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TicketFormState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketFormState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketFormState()';
  }
}

/// @nodoc
class $TicketFormStateCopyWith<$Res> {
  $TicketFormStateCopyWith(
      TicketFormState _, $Res Function(TicketFormState) __);
}

/// Adds pattern-matching-related methods to [TicketFormState].
extension TicketFormStatePatterns on TicketFormState {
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
    TResult Function(TicketFormInitial value)? initial,
    TResult Function(TicketFormSubmitting value)? submitting,
    TResult Function(TicketFormSuccess value)? success,
    TResult Function(TicketFormFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial() when initial != null:
        return initial(_that);
      case TicketFormSubmitting() when submitting != null:
        return submitting(_that);
      case TicketFormSuccess() when success != null:
        return success(_that);
      case TicketFormFailureState() when failure != null:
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
    required TResult Function(TicketFormInitial value) initial,
    required TResult Function(TicketFormSubmitting value) submitting,
    required TResult Function(TicketFormSuccess value) success,
    required TResult Function(TicketFormFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial():
        return initial(_that);
      case TicketFormSubmitting():
        return submitting(_that);
      case TicketFormSuccess():
        return success(_that);
      case TicketFormFailureState():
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
    TResult? Function(TicketFormInitial value)? initial,
    TResult? Function(TicketFormSubmitting value)? submitting,
    TResult? Function(TicketFormSuccess value)? success,
    TResult? Function(TicketFormFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial() when initial != null:
        return initial(_that);
      case TicketFormSubmitting() when submitting != null:
        return submitting(_that);
      case TicketFormSuccess() when success != null:
        return success(_that);
      case TicketFormFailureState() when failure != null:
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
    TResult Function(Ticket ticket)? success,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial() when initial != null:
        return initial();
      case TicketFormSubmitting() when submitting != null:
        return submitting();
      case TicketFormSuccess() when success != null:
        return success(_that.ticket);
      case TicketFormFailureState() when failure != null:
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
    required TResult Function(Ticket ticket) success,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial():
        return initial();
      case TicketFormSubmitting():
        return submitting();
      case TicketFormSuccess():
        return success(_that.ticket);
      case TicketFormFailureState():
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
    TResult? Function(Ticket ticket)? success,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketFormInitial() when initial != null:
        return initial();
      case TicketFormSubmitting() when submitting != null:
        return submitting();
      case TicketFormSuccess() when success != null:
        return success(_that.ticket);
      case TicketFormFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TicketFormInitial implements TicketFormState {
  const TicketFormInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketFormInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketFormState.initial()';
  }
}

/// @nodoc

class TicketFormSubmitting implements TicketFormState {
  const TicketFormSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketFormSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketFormState.submitting()';
  }
}

/// @nodoc

class TicketFormSuccess implements TicketFormState {
  const TicketFormSuccess(this.ticket);

  final Ticket ticket;

  /// Create a copy of TicketFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketFormSuccessCopyWith<TicketFormSuccess> get copyWith =>
      _$TicketFormSuccessCopyWithImpl<TicketFormSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketFormSuccess &&
            (identical(other.ticket, ticket) || other.ticket == ticket));
  }

  @override
  int get hashCode => Object.hash(runtimeType, ticket);

  @override
  String toString() {
    return 'TicketFormState.success(ticket: $ticket)';
  }
}

/// @nodoc
abstract mixin class $TicketFormSuccessCopyWith<$Res>
    implements $TicketFormStateCopyWith<$Res> {
  factory $TicketFormSuccessCopyWith(
          TicketFormSuccess value, $Res Function(TicketFormSuccess) _then) =
      _$TicketFormSuccessCopyWithImpl;
  @useResult
  $Res call({Ticket ticket});

  $TicketCopyWith<$Res> get ticket;
}

/// @nodoc
class _$TicketFormSuccessCopyWithImpl<$Res>
    implements $TicketFormSuccessCopyWith<$Res> {
  _$TicketFormSuccessCopyWithImpl(this._self, this._then);

  final TicketFormSuccess _self;
  final $Res Function(TicketFormSuccess) _then;

  /// Create a copy of TicketFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? ticket = null,
  }) {
    return _then(TicketFormSuccess(
      null == ticket
          ? _self.ticket
          : ticket // ignore: cast_nullable_to_non_nullable
              as Ticket,
    ));
  }

  /// Create a copy of TicketFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TicketCopyWith<$Res> get ticket {
    return $TicketCopyWith<$Res>(_self.ticket, (value) {
      return _then(_self.copyWith(ticket: value));
    });
  }
}

/// @nodoc

class TicketFormFailureState implements TicketFormState {
  const TicketFormFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of TicketFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketFormFailureStateCopyWith<TicketFormFailureState> get copyWith =>
      _$TicketFormFailureStateCopyWithImpl<TicketFormFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketFormFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'TicketFormState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $TicketFormFailureStateCopyWith<$Res>
    implements $TicketFormStateCopyWith<$Res> {
  factory $TicketFormFailureStateCopyWith(TicketFormFailureState value,
          $Res Function(TicketFormFailureState) _then) =
      _$TicketFormFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$TicketFormFailureStateCopyWithImpl<$Res>
    implements $TicketFormFailureStateCopyWith<$Res> {
  _$TicketFormFailureStateCopyWithImpl(this._self, this._then);

  final TicketFormFailureState _self;
  final $Res Function(TicketFormFailureState) _then;

  /// Create a copy of TicketFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(TicketFormFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of TicketFormState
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
