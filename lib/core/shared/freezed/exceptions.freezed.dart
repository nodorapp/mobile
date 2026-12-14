// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exceptions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppException {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AppException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppException()';
  }
}

/// @nodoc
class $AppExceptionCopyWith<$Res> {
  $AppExceptionCopyWith(AppException _, $Res Function(AppException) __);
}

/// Adds pattern-matching-related methods to [AppException].
extension AppExceptionPatterns on AppException {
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
    TResult Function(ConnectionException value)? connection,
    TResult Function(ServerException value)? server,
    TResult Function(CacheException value)? cache,
    TResult Function(TimeoutException value)? timeout,
    TResult Function(UnauthorizedException value)? unauthorized,
    TResult Function(CancelledException value)? cancelled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException() when connection != null:
        return connection(_that);
      case ServerException() when server != null:
        return server(_that);
      case CacheException() when cache != null:
        return cache(_that);
      case TimeoutException() when timeout != null:
        return timeout(_that);
      case UnauthorizedException() when unauthorized != null:
        return unauthorized(_that);
      case CancelledException() when cancelled != null:
        return cancelled(_that);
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
    required TResult Function(ConnectionException value) connection,
    required TResult Function(ServerException value) server,
    required TResult Function(CacheException value) cache,
    required TResult Function(TimeoutException value) timeout,
    required TResult Function(UnauthorizedException value) unauthorized,
    required TResult Function(CancelledException value) cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException():
        return connection(_that);
      case ServerException():
        return server(_that);
      case CacheException():
        return cache(_that);
      case TimeoutException():
        return timeout(_that);
      case UnauthorizedException():
        return unauthorized(_that);
      case CancelledException():
        return cancelled(_that);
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
    TResult? Function(ConnectionException value)? connection,
    TResult? Function(ServerException value)? server,
    TResult? Function(CacheException value)? cache,
    TResult? Function(TimeoutException value)? timeout,
    TResult? Function(UnauthorizedException value)? unauthorized,
    TResult? Function(CancelledException value)? cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException() when connection != null:
        return connection(_that);
      case ServerException() when server != null:
        return server(_that);
      case CacheException() when cache != null:
        return cache(_that);
      case TimeoutException() when timeout != null:
        return timeout(_that);
      case UnauthorizedException() when unauthorized != null:
        return unauthorized(_that);
      case CancelledException() when cancelled != null:
        return cancelled(_that);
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
    TResult Function()? connection,
    TResult Function(String message)? server,
    TResult Function()? cache,
    TResult Function()? timeout,
    TResult Function(String message)? unauthorized,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException() when connection != null:
        return connection();
      case ServerException() when server != null:
        return server(_that.message);
      case CacheException() when cache != null:
        return cache();
      case TimeoutException() when timeout != null:
        return timeout();
      case UnauthorizedException() when unauthorized != null:
        return unauthorized(_that.message);
      case CancelledException() when cancelled != null:
        return cancelled();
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
    required TResult Function() connection,
    required TResult Function(String message) server,
    required TResult Function() cache,
    required TResult Function() timeout,
    required TResult Function(String message) unauthorized,
    required TResult Function() cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException():
        return connection();
      case ServerException():
        return server(_that.message);
      case CacheException():
        return cache();
      case TimeoutException():
        return timeout();
      case UnauthorizedException():
        return unauthorized(_that.message);
      case CancelledException():
        return cancelled();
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
    TResult? Function()? connection,
    TResult? Function(String message)? server,
    TResult? Function()? cache,
    TResult? Function()? timeout,
    TResult? Function(String message)? unauthorized,
    TResult? Function()? cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionException() when connection != null:
        return connection();
      case ServerException() when server != null:
        return server(_that.message);
      case CacheException() when cache != null:
        return cache();
      case TimeoutException() when timeout != null:
        return timeout();
      case UnauthorizedException() when unauthorized != null:
        return unauthorized(_that.message);
      case CancelledException() when cancelled != null:
        return cancelled();
      case _:
        return null;
    }
  }
}

/// @nodoc

class ConnectionException implements AppException {
  const ConnectionException();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ConnectionException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppException.connection()';
  }
}

/// @nodoc

class ServerException implements AppException {
  const ServerException({this.message = ''});

  @JsonKey()
  final String message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ServerExceptionCopyWith<ServerException> get copyWith =>
      _$ServerExceptionCopyWithImpl<ServerException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ServerException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.server(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ServerExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $ServerExceptionCopyWith(
          ServerException value, $Res Function(ServerException) _then) =
      _$ServerExceptionCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ServerExceptionCopyWithImpl<$Res>
    implements $ServerExceptionCopyWith<$Res> {
  _$ServerExceptionCopyWithImpl(this._self, this._then);

  final ServerException _self;
  final $Res Function(ServerException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ServerException(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CacheException implements AppException {
  const CacheException();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CacheException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppException.cache()';
  }
}

/// @nodoc

class TimeoutException implements AppException {
  const TimeoutException();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TimeoutException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppException.timeout()';
  }
}

/// @nodoc

class UnauthorizedException implements AppException {
  const UnauthorizedException({this.message = ''});

  @JsonKey()
  final String message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnauthorizedExceptionCopyWith<UnauthorizedException> get copyWith =>
      _$UnauthorizedExceptionCopyWithImpl<UnauthorizedException>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnauthorizedException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.unauthorized(message: $message)';
  }
}

/// @nodoc
abstract mixin class $UnauthorizedExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $UnauthorizedExceptionCopyWith(UnauthorizedException value,
          $Res Function(UnauthorizedException) _then) =
      _$UnauthorizedExceptionCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$UnauthorizedExceptionCopyWithImpl<$Res>
    implements $UnauthorizedExceptionCopyWith<$Res> {
  _$UnauthorizedExceptionCopyWithImpl(this._self, this._then);

  final UnauthorizedException _self;
  final $Res Function(UnauthorizedException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(UnauthorizedException(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CancelledException implements AppException {
  const CancelledException();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CancelledException);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppException.cancelled()';
  }
}

// dart format on
