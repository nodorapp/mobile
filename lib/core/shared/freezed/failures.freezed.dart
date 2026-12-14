// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppFailure {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AppFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppFailure()';
  }
}

/// @nodoc
class $AppFailureCopyWith<$Res> {
  $AppFailureCopyWith(AppFailure _, $Res Function(AppFailure) __);
}

/// Adds pattern-matching-related methods to [AppFailure].
extension AppFailurePatterns on AppFailure {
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
    TResult Function(ConnectionFailure value)? connection,
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(CancelledFailure value)? cancelled,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionFailure() when connection != null:
        return connection(_that);
      case ServerFailure() when server != null:
        return server(_that);
      case CacheFailure() when cache != null:
        return cache(_that);
      case TimeoutFailure() when timeout != null:
        return timeout(_that);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that);
      case CancelledFailure() when cancelled != null:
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
    required TResult Function(ConnectionFailure value) connection,
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(CancelledFailure value) cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionFailure():
        return connection(_that);
      case ServerFailure():
        return server(_that);
      case CacheFailure():
        return cache(_that);
      case TimeoutFailure():
        return timeout(_that);
      case UnauthorizedFailure():
        return unauthorized(_that);
      case CancelledFailure():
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
    TResult? Function(ConnectionFailure value)? connection,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(CancelledFailure value)? cancelled,
  }) {
    final _that = this;
    switch (_that) {
      case ConnectionFailure() when connection != null:
        return connection(_that);
      case ServerFailure() when server != null:
        return server(_that);
      case CacheFailure() when cache != null:
        return cache(_that);
      case TimeoutFailure() when timeout != null:
        return timeout(_that);
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that);
      case CancelledFailure() when cancelled != null:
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
      case ConnectionFailure() when connection != null:
        return connection();
      case ServerFailure() when server != null:
        return server(_that.message);
      case CacheFailure() when cache != null:
        return cache();
      case TimeoutFailure() when timeout != null:
        return timeout();
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that.message);
      case CancelledFailure() when cancelled != null:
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
      case ConnectionFailure():
        return connection();
      case ServerFailure():
        return server(_that.message);
      case CacheFailure():
        return cache();
      case TimeoutFailure():
        return timeout();
      case UnauthorizedFailure():
        return unauthorized(_that.message);
      case CancelledFailure():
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
      case ConnectionFailure() when connection != null:
        return connection();
      case ServerFailure() when server != null:
        return server(_that.message);
      case CacheFailure() when cache != null:
        return cache();
      case TimeoutFailure() when timeout != null:
        return timeout();
      case UnauthorizedFailure() when unauthorized != null:
        return unauthorized(_that.message);
      case CancelledFailure() when cancelled != null:
        return cancelled();
      case _:
        return null;
    }
  }
}

/// @nodoc

class ConnectionFailure implements AppFailure {
  const ConnectionFailure();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ConnectionFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppFailure.connection()';
  }
}

/// @nodoc

class ServerFailure implements AppFailure {
  const ServerFailure({this.message = ''});

  @JsonKey()
  final String message;

  /// Create a copy of AppFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ServerFailureCopyWith<ServerFailure> get copyWith =>
      _$ServerFailureCopyWithImpl<ServerFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ServerFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppFailure.server(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ServerFailureCopyWith<$Res>
    implements $AppFailureCopyWith<$Res> {
  factory $ServerFailureCopyWith(
          ServerFailure value, $Res Function(ServerFailure) _then) =
      _$ServerFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ServerFailureCopyWithImpl<$Res>
    implements $ServerFailureCopyWith<$Res> {
  _$ServerFailureCopyWithImpl(this._self, this._then);

  final ServerFailure _self;
  final $Res Function(ServerFailure) _then;

  /// Create a copy of AppFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ServerFailure(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CacheFailure implements AppFailure {
  const CacheFailure();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CacheFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppFailure.cache()';
  }
}

/// @nodoc

class TimeoutFailure implements AppFailure {
  const TimeoutFailure();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TimeoutFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppFailure.timeout()';
  }
}

/// @nodoc

class UnauthorizedFailure implements AppFailure {
  const UnauthorizedFailure({this.message = ''});

  @JsonKey()
  final String message;

  /// Create a copy of AppFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnauthorizedFailureCopyWith<UnauthorizedFailure> get copyWith =>
      _$UnauthorizedFailureCopyWithImpl<UnauthorizedFailure>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnauthorizedFailure &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppFailure.unauthorized(message: $message)';
  }
}

/// @nodoc
abstract mixin class $UnauthorizedFailureCopyWith<$Res>
    implements $AppFailureCopyWith<$Res> {
  factory $UnauthorizedFailureCopyWith(
          UnauthorizedFailure value, $Res Function(UnauthorizedFailure) _then) =
      _$UnauthorizedFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$UnauthorizedFailureCopyWithImpl<$Res>
    implements $UnauthorizedFailureCopyWith<$Res> {
  _$UnauthorizedFailureCopyWithImpl(this._self, this._then);

  final UnauthorizedFailure _self;
  final $Res Function(UnauthorizedFailure) _then;

  /// Create a copy of AppFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(UnauthorizedFailure(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CancelledFailure implements AppFailure {
  const CancelledFailure();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CancelledFailure);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AppFailure.cancelled()';
  }
}

// dart format on
