// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TicketDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketDetailState()';
  }
}

/// @nodoc
class $TicketDetailStateCopyWith<$Res> {
  $TicketDetailStateCopyWith(
      TicketDetailState _, $Res Function(TicketDetailState) __);
}

/// Adds pattern-matching-related methods to [TicketDetailState].
extension TicketDetailStatePatterns on TicketDetailState {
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
    TResult Function(TicketDetailInitial value)? initial,
    TResult Function(TicketDetailLoading value)? loading,
    TResult Function(TicketDetailLoaded value)? loaded,
    TResult Function(TicketDetailFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial() when initial != null:
        return initial(_that);
      case TicketDetailLoading() when loading != null:
        return loading(_that);
      case TicketDetailLoaded() when loaded != null:
        return loaded(_that);
      case TicketDetailFailureState() when failure != null:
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
    required TResult Function(TicketDetailInitial value) initial,
    required TResult Function(TicketDetailLoading value) loading,
    required TResult Function(TicketDetailLoaded value) loaded,
    required TResult Function(TicketDetailFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial():
        return initial(_that);
      case TicketDetailLoading():
        return loading(_that);
      case TicketDetailLoaded():
        return loaded(_that);
      case TicketDetailFailureState():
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
    TResult? Function(TicketDetailInitial value)? initial,
    TResult? Function(TicketDetailLoading value)? loading,
    TResult? Function(TicketDetailLoaded value)? loaded,
    TResult? Function(TicketDetailFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial() when initial != null:
        return initial(_that);
      case TicketDetailLoading() when loading != null:
        return loading(_that);
      case TicketDetailLoaded() when loaded != null:
        return loaded(_that);
      case TicketDetailFailureState() when failure != null:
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
    TResult Function(List<TicketMessage> messages,
            Map<String, List<TicketAttachment>> attachmentsByMessageId)?
        loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial() when initial != null:
        return initial();
      case TicketDetailLoading() when loading != null:
        return loading();
      case TicketDetailLoaded() when loaded != null:
        return loaded(_that.messages, _that.attachmentsByMessageId);
      case TicketDetailFailureState() when failure != null:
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
    required TResult Function(List<TicketMessage> messages,
            Map<String, List<TicketAttachment>> attachmentsByMessageId)
        loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial():
        return initial();
      case TicketDetailLoading():
        return loading();
      case TicketDetailLoaded():
        return loaded(_that.messages, _that.attachmentsByMessageId);
      case TicketDetailFailureState():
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
    TResult? Function(List<TicketMessage> messages,
            Map<String, List<TicketAttachment>> attachmentsByMessageId)?
        loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case TicketDetailInitial() when initial != null:
        return initial();
      case TicketDetailLoading() when loading != null:
        return loading();
      case TicketDetailLoaded() when loaded != null:
        return loaded(_that.messages, _that.attachmentsByMessageId);
      case TicketDetailFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TicketDetailInitial implements TicketDetailState {
  const TicketDetailInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketDetailInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketDetailState.initial()';
  }
}

/// @nodoc

class TicketDetailLoading implements TicketDetailState {
  const TicketDetailLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TicketDetailLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TicketDetailState.loading()';
  }
}

/// @nodoc

class TicketDetailLoaded implements TicketDetailState {
  const TicketDetailLoaded(
      {required final List<TicketMessage> messages,
      required final Map<String, List<TicketAttachment>>
          attachmentsByMessageId})
      : _messages = messages,
        _attachmentsByMessageId = attachmentsByMessageId;

  final List<TicketMessage> _messages;
  List<TicketMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  final Map<String, List<TicketAttachment>> _attachmentsByMessageId;
  Map<String, List<TicketAttachment>> get attachmentsByMessageId {
    if (_attachmentsByMessageId is EqualUnmodifiableMapView)
      return _attachmentsByMessageId;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_attachmentsByMessageId);
  }

  /// Create a copy of TicketDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketDetailLoadedCopyWith<TicketDetailLoaded> get copyWith =>
      _$TicketDetailLoadedCopyWithImpl<TicketDetailLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketDetailLoaded &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            const DeepCollectionEquality().equals(
                other._attachmentsByMessageId, _attachmentsByMessageId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_messages),
      const DeepCollectionEquality().hash(_attachmentsByMessageId));

  @override
  String toString() {
    return 'TicketDetailState.loaded(messages: $messages, attachmentsByMessageId: $attachmentsByMessageId)';
  }
}

/// @nodoc
abstract mixin class $TicketDetailLoadedCopyWith<$Res>
    implements $TicketDetailStateCopyWith<$Res> {
  factory $TicketDetailLoadedCopyWith(
          TicketDetailLoaded value, $Res Function(TicketDetailLoaded) _then) =
      _$TicketDetailLoadedCopyWithImpl;
  @useResult
  $Res call(
      {List<TicketMessage> messages,
      Map<String, List<TicketAttachment>> attachmentsByMessageId});
}

/// @nodoc
class _$TicketDetailLoadedCopyWithImpl<$Res>
    implements $TicketDetailLoadedCopyWith<$Res> {
  _$TicketDetailLoadedCopyWithImpl(this._self, this._then);

  final TicketDetailLoaded _self;
  final $Res Function(TicketDetailLoaded) _then;

  /// Create a copy of TicketDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? messages = null,
    Object? attachmentsByMessageId = null,
  }) {
    return _then(TicketDetailLoaded(
      messages: null == messages
          ? _self._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<TicketMessage>,
      attachmentsByMessageId: null == attachmentsByMessageId
          ? _self._attachmentsByMessageId
          : attachmentsByMessageId // ignore: cast_nullable_to_non_nullable
              as Map<String, List<TicketAttachment>>,
    ));
  }
}

/// @nodoc

class TicketDetailFailureState implements TicketDetailState {
  const TicketDetailFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of TicketDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TicketDetailFailureStateCopyWith<TicketDetailFailureState> get copyWith =>
      _$TicketDetailFailureStateCopyWithImpl<TicketDetailFailureState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TicketDetailFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'TicketDetailState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $TicketDetailFailureStateCopyWith<$Res>
    implements $TicketDetailStateCopyWith<$Res> {
  factory $TicketDetailFailureStateCopyWith(TicketDetailFailureState value,
          $Res Function(TicketDetailFailureState) _then) =
      _$TicketDetailFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$TicketDetailFailureStateCopyWithImpl<$Res>
    implements $TicketDetailFailureStateCopyWith<$Res> {
  _$TicketDetailFailureStateCopyWithImpl(this._self, this._then);

  final TicketDetailFailureState _self;
  final $Res Function(TicketDetailFailureState) _then;

  /// Create a copy of TicketDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(TicketDetailFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of TicketDetailState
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
