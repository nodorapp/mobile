// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'minute_participant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MinuteParticipant {
  String get minuteId;
  String get userId;
  String get organizationId;
  bool get signed;
  String? get userEmail;
  String? get userName;
  DateTime? get signedAt;

  /// Create a copy of MinuteParticipant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteParticipantCopyWith<MinuteParticipant> get copyWith =>
      _$MinuteParticipantCopyWithImpl<MinuteParticipant>(
          this as MinuteParticipant, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipant &&
            (identical(other.minuteId, minuteId) ||
                other.minuteId == minuteId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.signed, signed) || other.signed == signed) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.signedAt, signedAt) ||
                other.signedAt == signedAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, minuteId, userId, organizationId,
      signed, userEmail, userName, signedAt);

  @override
  String toString() {
    return 'MinuteParticipant(minuteId: $minuteId, userId: $userId, organizationId: $organizationId, signed: $signed, userEmail: $userEmail, userName: $userName, signedAt: $signedAt)';
  }
}

/// @nodoc
abstract mixin class $MinuteParticipantCopyWith<$Res> {
  factory $MinuteParticipantCopyWith(
          MinuteParticipant value, $Res Function(MinuteParticipant) _then) =
      _$MinuteParticipantCopyWithImpl;
  @useResult
  $Res call(
      {String minuteId,
      String userId,
      String organizationId,
      bool signed,
      String? userEmail,
      String? userName,
      DateTime? signedAt});
}

/// @nodoc
class _$MinuteParticipantCopyWithImpl<$Res>
    implements $MinuteParticipantCopyWith<$Res> {
  _$MinuteParticipantCopyWithImpl(this._self, this._then);

  final MinuteParticipant _self;
  final $Res Function(MinuteParticipant) _then;

  /// Create a copy of MinuteParticipant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minuteId = null,
    Object? userId = null,
    Object? organizationId = null,
    Object? signed = null,
    Object? userEmail = freezed,
    Object? userName = freezed,
    Object? signedAt = freezed,
  }) {
    return _then(_self.copyWith(
      minuteId: null == minuteId
          ? _self.minuteId
          : minuteId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      signed: null == signed
          ? _self.signed
          : signed // ignore: cast_nullable_to_non_nullable
              as bool,
      userEmail: freezed == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      signedAt: freezed == signedAt
          ? _self.signedAt
          : signedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MinuteParticipant].
extension MinuteParticipantPatterns on MinuteParticipant {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MinuteParticipant value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_MinuteParticipant value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MinuteParticipant value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String minuteId,
            String userId,
            String organizationId,
            bool signed,
            String? userEmail,
            String? userName,
            DateTime? signedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant() when $default != null:
        return $default(_that.minuteId, _that.userId, _that.organizationId,
            _that.signed, _that.userEmail, _that.userName, _that.signedAt);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            String minuteId,
            String userId,
            String organizationId,
            bool signed,
            String? userEmail,
            String? userName,
            DateTime? signedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant():
        return $default(_that.minuteId, _that.userId, _that.organizationId,
            _that.signed, _that.userEmail, _that.userName, _that.signedAt);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String minuteId,
            String userId,
            String organizationId,
            bool signed,
            String? userEmail,
            String? userName,
            DateTime? signedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipant() when $default != null:
        return $default(_that.minuteId, _that.userId, _that.organizationId,
            _that.signed, _that.userEmail, _that.userName, _that.signedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MinuteParticipant implements MinuteParticipant {
  const _MinuteParticipant(
      {required this.minuteId,
      required this.userId,
      required this.organizationId,
      required this.signed,
      this.userEmail,
      this.userName,
      this.signedAt});

  @override
  final String minuteId;
  @override
  final String userId;
  @override
  final String organizationId;
  @override
  final bool signed;
  @override
  final String? userEmail;
  @override
  final String? userName;
  @override
  final DateTime? signedAt;

  /// Create a copy of MinuteParticipant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MinuteParticipantCopyWith<_MinuteParticipant> get copyWith =>
      __$MinuteParticipantCopyWithImpl<_MinuteParticipant>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MinuteParticipant &&
            (identical(other.minuteId, minuteId) ||
                other.minuteId == minuteId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.signed, signed) || other.signed == signed) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.signedAt, signedAt) ||
                other.signedAt == signedAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, minuteId, userId, organizationId,
      signed, userEmail, userName, signedAt);

  @override
  String toString() {
    return 'MinuteParticipant(minuteId: $minuteId, userId: $userId, organizationId: $organizationId, signed: $signed, userEmail: $userEmail, userName: $userName, signedAt: $signedAt)';
  }
}

/// @nodoc
abstract mixin class _$MinuteParticipantCopyWith<$Res>
    implements $MinuteParticipantCopyWith<$Res> {
  factory _$MinuteParticipantCopyWith(
          _MinuteParticipant value, $Res Function(_MinuteParticipant) _then) =
      __$MinuteParticipantCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String minuteId,
      String userId,
      String organizationId,
      bool signed,
      String? userEmail,
      String? userName,
      DateTime? signedAt});
}

/// @nodoc
class __$MinuteParticipantCopyWithImpl<$Res>
    implements _$MinuteParticipantCopyWith<$Res> {
  __$MinuteParticipantCopyWithImpl(this._self, this._then);

  final _MinuteParticipant _self;
  final $Res Function(_MinuteParticipant) _then;

  /// Create a copy of MinuteParticipant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? minuteId = null,
    Object? userId = null,
    Object? organizationId = null,
    Object? signed = null,
    Object? userEmail = freezed,
    Object? userName = freezed,
    Object? signedAt = freezed,
  }) {
    return _then(_MinuteParticipant(
      minuteId: null == minuteId
          ? _self.minuteId
          : minuteId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      signed: null == signed
          ? _self.signed
          : signed // ignore: cast_nullable_to_non_nullable
              as bool,
      userEmail: freezed == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      userName: freezed == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      signedAt: freezed == signedAt
          ? _self.signedAt
          : signedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
mixin _$MinuteParticipantInput {
  String get userId;
  String get organizationId;
  String get userEmail;
  String get userName;

  /// Create a copy of MinuteParticipantInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MinuteParticipantInputCopyWith<MinuteParticipantInput> get copyWith =>
      _$MinuteParticipantInputCopyWithImpl<MinuteParticipantInput>(
          this as MinuteParticipantInput, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MinuteParticipantInput &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, organizationId, userEmail, userName);

  @override
  String toString() {
    return 'MinuteParticipantInput(userId: $userId, organizationId: $organizationId, userEmail: $userEmail, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class $MinuteParticipantInputCopyWith<$Res> {
  factory $MinuteParticipantInputCopyWith(MinuteParticipantInput value,
          $Res Function(MinuteParticipantInput) _then) =
      _$MinuteParticipantInputCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String organizationId,
      String userEmail,
      String userName});
}

/// @nodoc
class _$MinuteParticipantInputCopyWithImpl<$Res>
    implements $MinuteParticipantInputCopyWith<$Res> {
  _$MinuteParticipantInputCopyWithImpl(this._self, this._then);

  final MinuteParticipantInput _self;
  final $Res Function(MinuteParticipantInput) _then;

  /// Create a copy of MinuteParticipantInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? organizationId = null,
    Object? userEmail = null,
    Object? userName = null,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      userEmail: null == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [MinuteParticipantInput].
extension MinuteParticipantInputPatterns on MinuteParticipantInput {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MinuteParticipantInput value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_MinuteParticipantInput value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MinuteParticipantInput value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String userId, String organizationId, String userEmail,
            String userName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput() when $default != null:
        return $default(_that.userId, _that.organizationId, _that.userEmail,
            _that.userName);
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
  TResult when<TResult extends Object?>(
    TResult Function(String userId, String organizationId, String userEmail,
            String userName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput():
        return $default(_that.userId, _that.organizationId, _that.userEmail,
            _that.userName);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String userId, String organizationId, String userEmail,
            String userName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MinuteParticipantInput() when $default != null:
        return $default(_that.userId, _that.organizationId, _that.userEmail,
            _that.userName);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MinuteParticipantInput implements MinuteParticipantInput {
  const _MinuteParticipantInput(
      {required this.userId,
      required this.organizationId,
      required this.userEmail,
      required this.userName});

  @override
  final String userId;
  @override
  final String organizationId;
  @override
  final String userEmail;
  @override
  final String userName;

  /// Create a copy of MinuteParticipantInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MinuteParticipantInputCopyWith<_MinuteParticipantInput> get copyWith =>
      __$MinuteParticipantInputCopyWithImpl<_MinuteParticipantInput>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MinuteParticipantInput &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.userName, userName) ||
                other.userName == userName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, organizationId, userEmail, userName);

  @override
  String toString() {
    return 'MinuteParticipantInput(userId: $userId, organizationId: $organizationId, userEmail: $userEmail, userName: $userName)';
  }
}

/// @nodoc
abstract mixin class _$MinuteParticipantInputCopyWith<$Res>
    implements $MinuteParticipantInputCopyWith<$Res> {
  factory _$MinuteParticipantInputCopyWith(_MinuteParticipantInput value,
          $Res Function(_MinuteParticipantInput) _then) =
      __$MinuteParticipantInputCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String organizationId,
      String userEmail,
      String userName});
}

/// @nodoc
class __$MinuteParticipantInputCopyWithImpl<$Res>
    implements _$MinuteParticipantInputCopyWith<$Res> {
  __$MinuteParticipantInputCopyWithImpl(this._self, this._then);

  final _MinuteParticipantInput _self;
  final $Res Function(_MinuteParticipantInput) _then;

  /// Create a copy of MinuteParticipantInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? organizationId = null,
    Object? userEmail = null,
    Object? userName = null,
  }) {
    return _then(_MinuteParticipantInput(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      userEmail: null == userEmail
          ? _self.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
