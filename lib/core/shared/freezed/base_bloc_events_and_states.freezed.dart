// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_bloc_events_and_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BaseEvent<T> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BaseEvent<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseEvent<$T>()';
  }
}

/// @nodoc
class $BaseEventCopyWith<T, $Res> {
  $BaseEventCopyWith(BaseEvent<T> _, $Res Function(BaseEvent<T>) __);
}

/// Adds pattern-matching-related methods to [BaseEvent].
extension BaseEventPatterns<T> on BaseEvent<T> {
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
    TResult Function(Loaded<T> value)? loaded,
    TResult Function(Added<T> value)? added,
    TResult Function(Updated<T> value)? updated,
    TResult Function(Removed<T> value)? removed,
    TResult Function(Resetted<T> value)? resetted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Loaded() when loaded != null:
        return loaded(_that);
      case Added() when added != null:
        return added(_that);
      case Updated() when updated != null:
        return updated(_that);
      case Removed() when removed != null:
        return removed(_that);
      case Resetted() when resetted != null:
        return resetted(_that);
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
    required TResult Function(Loaded<T> value) loaded,
    required TResult Function(Added<T> value) added,
    required TResult Function(Updated<T> value) updated,
    required TResult Function(Removed<T> value) removed,
    required TResult Function(Resetted<T> value) resetted,
  }) {
    final _that = this;
    switch (_that) {
      case Loaded():
        return loaded(_that);
      case Added():
        return added(_that);
      case Updated():
        return updated(_that);
      case Removed():
        return removed(_that);
      case Resetted():
        return resetted(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Loaded<T> value)? loaded,
    TResult? Function(Added<T> value)? added,
    TResult? Function(Updated<T> value)? updated,
    TResult? Function(Removed<T> value)? removed,
    TResult? Function(Resetted<T> value)? resetted,
  }) {
    final _that = this;
    switch (_that) {
      case Loaded() when loaded != null:
        return loaded(_that);
      case Added() when added != null:
        return added(_that);
      case Updated() when updated != null:
        return updated(_that);
      case Removed() when removed != null:
        return removed(_that);
      case Resetted() when resetted != null:
        return resetted(_that);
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
    TResult Function(T? data)? loaded,
    TResult Function(T data)? added,
    TResult Function(T data)? updated,
    TResult Function(T data)? removed,
    TResult Function()? resetted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Loaded() when loaded != null:
        return loaded(_that.data);
      case Added() when added != null:
        return added(_that.data);
      case Updated() when updated != null:
        return updated(_that.data);
      case Removed() when removed != null:
        return removed(_that.data);
      case Resetted() when resetted != null:
        return resetted();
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
    required TResult Function(T? data) loaded,
    required TResult Function(T data) added,
    required TResult Function(T data) updated,
    required TResult Function(T data) removed,
    required TResult Function() resetted,
  }) {
    final _that = this;
    switch (_that) {
      case Loaded():
        return loaded(_that.data);
      case Added():
        return added(_that.data);
      case Updated():
        return updated(_that.data);
      case Removed():
        return removed(_that.data);
      case Resetted():
        return resetted();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(T? data)? loaded,
    TResult? Function(T data)? added,
    TResult? Function(T data)? updated,
    TResult? Function(T data)? removed,
    TResult? Function()? resetted,
  }) {
    final _that = this;
    switch (_that) {
      case Loaded() when loaded != null:
        return loaded(_that.data);
      case Added() when added != null:
        return added(_that.data);
      case Updated() when updated != null:
        return updated(_that.data);
      case Removed() when removed != null:
        return removed(_that.data);
      case Resetted() when resetted != null:
        return resetted();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Loaded<T> implements BaseEvent<T> {
  const Loaded([this.data]);

  final T? data;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadedCopyWith<T, Loaded<T>> get copyWith =>
      _$LoadedCopyWithImpl<T, Loaded<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Loaded<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseEvent<$T>.loaded(data: $data)';
  }
}

/// @nodoc
abstract mixin class $LoadedCopyWith<T, $Res>
    implements $BaseEventCopyWith<T, $Res> {
  factory $LoadedCopyWith(Loaded<T> value, $Res Function(Loaded<T>) _then) =
      _$LoadedCopyWithImpl;
  @useResult
  $Res call({T? data});
}

/// @nodoc
class _$LoadedCopyWithImpl<T, $Res> implements $LoadedCopyWith<T, $Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded<T> _self;
  final $Res Function(Loaded<T>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(Loaded<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
    ));
  }
}

/// @nodoc

class Added<T> implements BaseEvent<T> {
  const Added(this.data);

  final T data;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddedCopyWith<T, Added<T>> get copyWith =>
      _$AddedCopyWithImpl<T, Added<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Added<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseEvent<$T>.added(data: $data)';
  }
}

/// @nodoc
abstract mixin class $AddedCopyWith<T, $Res>
    implements $BaseEventCopyWith<T, $Res> {
  factory $AddedCopyWith(Added<T> value, $Res Function(Added<T>) _then) =
      _$AddedCopyWithImpl;
  @useResult
  $Res call({T data});
}

/// @nodoc
class _$AddedCopyWithImpl<T, $Res> implements $AddedCopyWith<T, $Res> {
  _$AddedCopyWithImpl(this._self, this._then);

  final Added<T> _self;
  final $Res Function(Added<T>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(Added<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class Updated<T> implements BaseEvent<T> {
  const Updated(this.data);

  final T data;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatedCopyWith<T, Updated<T>> get copyWith =>
      _$UpdatedCopyWithImpl<T, Updated<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Updated<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseEvent<$T>.updated(data: $data)';
  }
}

/// @nodoc
abstract mixin class $UpdatedCopyWith<T, $Res>
    implements $BaseEventCopyWith<T, $Res> {
  factory $UpdatedCopyWith(Updated<T> value, $Res Function(Updated<T>) _then) =
      _$UpdatedCopyWithImpl;
  @useResult
  $Res call({T data});
}

/// @nodoc
class _$UpdatedCopyWithImpl<T, $Res> implements $UpdatedCopyWith<T, $Res> {
  _$UpdatedCopyWithImpl(this._self, this._then);

  final Updated<T> _self;
  final $Res Function(Updated<T>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(Updated<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class Removed<T> implements BaseEvent<T> {
  const Removed(this.data);

  final T data;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RemovedCopyWith<T, Removed<T>> get copyWith =>
      _$RemovedCopyWithImpl<T, Removed<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Removed<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseEvent<$T>.removed(data: $data)';
  }
}

/// @nodoc
abstract mixin class $RemovedCopyWith<T, $Res>
    implements $BaseEventCopyWith<T, $Res> {
  factory $RemovedCopyWith(Removed<T> value, $Res Function(Removed<T>) _then) =
      _$RemovedCopyWithImpl;
  @useResult
  $Res call({T data});
}

/// @nodoc
class _$RemovedCopyWithImpl<T, $Res> implements $RemovedCopyWith<T, $Res> {
  _$RemovedCopyWithImpl(this._self, this._then);

  final Removed<T> _self;
  final $Res Function(Removed<T>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(Removed<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class Resetted<T> implements BaseEvent<T> {
  const Resetted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Resetted<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseEvent<$T>.resetted()';
  }
}

/// @nodoc
mixin _$BaseState<T> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BaseState<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseState<$T>()';
  }
}

/// @nodoc
class $BaseStateCopyWith<T, $Res> {
  $BaseStateCopyWith(BaseState<T> _, $Res Function(BaseState<T>) __);
}

/// Adds pattern-matching-related methods to [BaseState].
extension BaseStatePatterns<T> on BaseState<T> {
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
    TResult Function(Initial<T> value)? initial,
    TResult Function(LoadInProgress<T> value)? loadInProgress,
    TResult Function(LoadSuccess<T> value)? loadSuccess,
    TResult Function(LoadFailure<T> value)? loadFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case LoadInProgress() when loadInProgress != null:
        return loadInProgress(_that);
      case LoadSuccess() when loadSuccess != null:
        return loadSuccess(_that);
      case LoadFailure() when loadFailure != null:
        return loadFailure(_that);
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
    required TResult Function(Initial<T> value) initial,
    required TResult Function(LoadInProgress<T> value) loadInProgress,
    required TResult Function(LoadSuccess<T> value) loadSuccess,
    required TResult Function(LoadFailure<T> value) loadFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case LoadInProgress():
        return loadInProgress(_that);
      case LoadSuccess():
        return loadSuccess(_that);
      case LoadFailure():
        return loadFailure(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(LoadInProgress<T> value)? loadInProgress,
    TResult? Function(LoadSuccess<T> value)? loadSuccess,
    TResult? Function(LoadFailure<T> value)? loadFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case LoadInProgress() when loadInProgress != null:
        return loadInProgress(_that);
      case LoadSuccess() when loadSuccess != null:
        return loadSuccess(_that);
      case LoadFailure() when loadFailure != null:
        return loadFailure(_that);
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
    TResult Function()? loadInProgress,
    TResult Function(T data)? loadSuccess,
    TResult Function(String message)? loadFailure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case LoadInProgress() when loadInProgress != null:
        return loadInProgress();
      case LoadSuccess() when loadSuccess != null:
        return loadSuccess(_that.data);
      case LoadFailure() when loadFailure != null:
        return loadFailure(_that.message);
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
    required TResult Function() loadInProgress,
    required TResult Function(T data) loadSuccess,
    required TResult Function(String message) loadFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case LoadInProgress():
        return loadInProgress();
      case LoadSuccess():
        return loadSuccess(_that.data);
      case LoadFailure():
        return loadFailure(_that.message);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loadInProgress,
    TResult? Function(T data)? loadSuccess,
    TResult? Function(String message)? loadFailure,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case LoadInProgress() when loadInProgress != null:
        return loadInProgress();
      case LoadSuccess() when loadSuccess != null:
        return loadSuccess(_that.data);
      case LoadFailure() when loadFailure != null:
        return loadFailure(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial<T> implements BaseState<T> {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseState<$T>.initial()';
  }
}

/// @nodoc

class LoadInProgress<T> implements BaseState<T> {
  const LoadInProgress();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadInProgress<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseState<$T>.loadInProgress()';
  }
}

/// @nodoc

class LoadSuccess<T> implements BaseState<T> {
  const LoadSuccess(this.data);

  final T data;

  /// Create a copy of BaseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadSuccessCopyWith<T, LoadSuccess<T>> get copyWith =>
      _$LoadSuccessCopyWithImpl<T, LoadSuccess<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadSuccess<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'BaseState<$T>.loadSuccess(data: $data)';
  }
}

/// @nodoc
abstract mixin class $LoadSuccessCopyWith<T, $Res>
    implements $BaseStateCopyWith<T, $Res> {
  factory $LoadSuccessCopyWith(
          LoadSuccess<T> value, $Res Function(LoadSuccess<T>) _then) =
      _$LoadSuccessCopyWithImpl;
  @useResult
  $Res call({T data});
}

/// @nodoc
class _$LoadSuccessCopyWithImpl<T, $Res>
    implements $LoadSuccessCopyWith<T, $Res> {
  _$LoadSuccessCopyWithImpl(this._self, this._then);

  final LoadSuccess<T> _self;
  final $Res Function(LoadSuccess<T>) _then;

  /// Create a copy of BaseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? data = freezed,
  }) {
    return _then(LoadSuccess<T>(
      freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class LoadFailure<T> implements BaseState<T> {
  const LoadFailure(this.message);

  final String message;

  /// Create a copy of BaseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadFailureCopyWith<T, LoadFailure<T>> get copyWith =>
      _$LoadFailureCopyWithImpl<T, LoadFailure<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadFailure<T> &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'BaseState<$T>.loadFailure(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LoadFailureCopyWith<T, $Res>
    implements $BaseStateCopyWith<T, $Res> {
  factory $LoadFailureCopyWith(
          LoadFailure<T> value, $Res Function(LoadFailure<T>) _then) =
      _$LoadFailureCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$LoadFailureCopyWithImpl<T, $Res>
    implements $LoadFailureCopyWith<T, $Res> {
  _$LoadFailureCopyWithImpl(this._self, this._then);

  final LoadFailure<T> _self;
  final $Res Function(LoadFailure<T>) _then;

  /// Create a copy of BaseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(LoadFailure<T>(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
