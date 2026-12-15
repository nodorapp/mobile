// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_media_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationMediaState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationMediaState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationMediaState()';
  }
}

/// @nodoc
class $ObservationMediaStateCopyWith<$Res> {
  $ObservationMediaStateCopyWith(
      ObservationMediaState _, $Res Function(ObservationMediaState) __);
}

/// Adds pattern-matching-related methods to [ObservationMediaState].
extension ObservationMediaStatePatterns on ObservationMediaState {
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
    TResult Function(ObservationMediaInitial value)? initial,
    TResult Function(ObservationMediaLoading value)? loading,
    TResult Function(ObservationMediaLoaded value)? loaded,
    TResult Function(ObservationMediaAttaching value)? attaching,
    TResult Function(ObservationMediaFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial() when initial != null:
        return initial(_that);
      case ObservationMediaLoading() when loading != null:
        return loading(_that);
      case ObservationMediaLoaded() when loaded != null:
        return loaded(_that);
      case ObservationMediaAttaching() when attaching != null:
        return attaching(_that);
      case ObservationMediaFailureState() when failure != null:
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
    required TResult Function(ObservationMediaInitial value) initial,
    required TResult Function(ObservationMediaLoading value) loading,
    required TResult Function(ObservationMediaLoaded value) loaded,
    required TResult Function(ObservationMediaAttaching value) attaching,
    required TResult Function(ObservationMediaFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial():
        return initial(_that);
      case ObservationMediaLoading():
        return loading(_that);
      case ObservationMediaLoaded():
        return loaded(_that);
      case ObservationMediaAttaching():
        return attaching(_that);
      case ObservationMediaFailureState():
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
    TResult? Function(ObservationMediaInitial value)? initial,
    TResult? Function(ObservationMediaLoading value)? loading,
    TResult? Function(ObservationMediaLoaded value)? loaded,
    TResult? Function(ObservationMediaAttaching value)? attaching,
    TResult? Function(ObservationMediaFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial() when initial != null:
        return initial(_that);
      case ObservationMediaLoading() when loading != null:
        return loading(_that);
      case ObservationMediaLoaded() when loaded != null:
        return loaded(_that);
      case ObservationMediaAttaching() when attaching != null:
        return attaching(_that);
      case ObservationMediaFailureState() when failure != null:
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
    TResult Function(List<ObservationMedia> media)? loaded,
    TResult Function(List<ObservationMedia> media)? attaching,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial() when initial != null:
        return initial();
      case ObservationMediaLoading() when loading != null:
        return loading();
      case ObservationMediaLoaded() when loaded != null:
        return loaded(_that.media);
      case ObservationMediaAttaching() when attaching != null:
        return attaching(_that.media);
      case ObservationMediaFailureState() when failure != null:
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
    required TResult Function(List<ObservationMedia> media) loaded,
    required TResult Function(List<ObservationMedia> media) attaching,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial():
        return initial();
      case ObservationMediaLoading():
        return loading();
      case ObservationMediaLoaded():
        return loaded(_that.media);
      case ObservationMediaAttaching():
        return attaching(_that.media);
      case ObservationMediaFailureState():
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
    TResult? Function(List<ObservationMedia> media)? loaded,
    TResult? Function(List<ObservationMedia> media)? attaching,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ObservationMediaInitial() when initial != null:
        return initial();
      case ObservationMediaLoading() when loading != null:
        return loading();
      case ObservationMediaLoaded() when loaded != null:
        return loaded(_that.media);
      case ObservationMediaAttaching() when attaching != null:
        return attaching(_that.media);
      case ObservationMediaFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ObservationMediaInitial implements ObservationMediaState {
  const ObservationMediaInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationMediaInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationMediaState.initial()';
  }
}

/// @nodoc

class ObservationMediaLoading implements ObservationMediaState {
  const ObservationMediaLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ObservationMediaLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ObservationMediaState.loading()';
  }
}

/// @nodoc

class ObservationMediaLoaded implements ObservationMediaState {
  const ObservationMediaLoaded(final List<ObservationMedia> media)
      : _media = media;

  final List<ObservationMedia> _media;
  List<ObservationMedia> get media {
    if (_media is EqualUnmodifiableListView) return _media;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_media);
  }

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationMediaLoadedCopyWith<ObservationMediaLoaded> get copyWith =>
      _$ObservationMediaLoadedCopyWithImpl<ObservationMediaLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationMediaLoaded &&
            const DeepCollectionEquality().equals(other._media, _media));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_media));

  @override
  String toString() {
    return 'ObservationMediaState.loaded(media: $media)';
  }
}

/// @nodoc
abstract mixin class $ObservationMediaLoadedCopyWith<$Res>
    implements $ObservationMediaStateCopyWith<$Res> {
  factory $ObservationMediaLoadedCopyWith(ObservationMediaLoaded value,
          $Res Function(ObservationMediaLoaded) _then) =
      _$ObservationMediaLoadedCopyWithImpl;
  @useResult
  $Res call({List<ObservationMedia> media});
}

/// @nodoc
class _$ObservationMediaLoadedCopyWithImpl<$Res>
    implements $ObservationMediaLoadedCopyWith<$Res> {
  _$ObservationMediaLoadedCopyWithImpl(this._self, this._then);

  final ObservationMediaLoaded _self;
  final $Res Function(ObservationMediaLoaded) _then;

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? media = null,
  }) {
    return _then(ObservationMediaLoaded(
      null == media
          ? _self._media
          : media // ignore: cast_nullable_to_non_nullable
              as List<ObservationMedia>,
    ));
  }
}

/// @nodoc

class ObservationMediaAttaching implements ObservationMediaState {
  const ObservationMediaAttaching(final List<ObservationMedia> media)
      : _media = media;

  final List<ObservationMedia> _media;
  List<ObservationMedia> get media {
    if (_media is EqualUnmodifiableListView) return _media;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_media);
  }

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationMediaAttachingCopyWith<ObservationMediaAttaching> get copyWith =>
      _$ObservationMediaAttachingCopyWithImpl<ObservationMediaAttaching>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationMediaAttaching &&
            const DeepCollectionEquality().equals(other._media, _media));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_media));

  @override
  String toString() {
    return 'ObservationMediaState.attaching(media: $media)';
  }
}

/// @nodoc
abstract mixin class $ObservationMediaAttachingCopyWith<$Res>
    implements $ObservationMediaStateCopyWith<$Res> {
  factory $ObservationMediaAttachingCopyWith(ObservationMediaAttaching value,
          $Res Function(ObservationMediaAttaching) _then) =
      _$ObservationMediaAttachingCopyWithImpl;
  @useResult
  $Res call({List<ObservationMedia> media});
}

/// @nodoc
class _$ObservationMediaAttachingCopyWithImpl<$Res>
    implements $ObservationMediaAttachingCopyWith<$Res> {
  _$ObservationMediaAttachingCopyWithImpl(this._self, this._then);

  final ObservationMediaAttaching _self;
  final $Res Function(ObservationMediaAttaching) _then;

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? media = null,
  }) {
    return _then(ObservationMediaAttaching(
      null == media
          ? _self._media
          : media // ignore: cast_nullable_to_non_nullable
              as List<ObservationMedia>,
    ));
  }
}

/// @nodoc

class ObservationMediaFailureState implements ObservationMediaState {
  const ObservationMediaFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ObservationMediaFailureStateCopyWith<ObservationMediaFailureState>
      get copyWith => _$ObservationMediaFailureStateCopyWithImpl<
          ObservationMediaFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ObservationMediaFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'ObservationMediaState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $ObservationMediaFailureStateCopyWith<$Res>
    implements $ObservationMediaStateCopyWith<$Res> {
  factory $ObservationMediaFailureStateCopyWith(
          ObservationMediaFailureState value,
          $Res Function(ObservationMediaFailureState) _then) =
      _$ObservationMediaFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$ObservationMediaFailureStateCopyWithImpl<$Res>
    implements $ObservationMediaFailureStateCopyWith<$Res> {
  _$ObservationMediaFailureStateCopyWithImpl(this._self, this._then);

  final ObservationMediaFailureState _self;
  final $Res Function(ObservationMediaFailureState) _then;

  /// Create a copy of ObservationMediaState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(ObservationMediaFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of ObservationMediaState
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
