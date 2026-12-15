// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'documents_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentsListState()';
  }
}

/// @nodoc
class $DocumentsListStateCopyWith<$Res> {
  $DocumentsListStateCopyWith(
      DocumentsListState _, $Res Function(DocumentsListState) __);
}

/// Adds pattern-matching-related methods to [DocumentsListState].
extension DocumentsListStatePatterns on DocumentsListState {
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
    TResult Function(DocumentsListInitial value)? initial,
    TResult Function(DocumentsListLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial() when initial != null:
        return initial(_that);
      case DocumentsListLoaded() when loaded != null:
        return loaded(_that);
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
    required TResult Function(DocumentsListInitial value) initial,
    required TResult Function(DocumentsListLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial():
        return initial(_that);
      case DocumentsListLoaded():
        return loaded(_that);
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
    TResult? Function(DocumentsListInitial value)? initial,
    TResult? Function(DocumentsListLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial() when initial != null:
        return initial(_that);
      case DocumentsListLoaded() when loaded != null:
        return loaded(_that);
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
    TResult Function(List<Document> documents)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial() when initial != null:
        return initial();
      case DocumentsListLoaded() when loaded != null:
        return loaded(_that.documents);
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
    required TResult Function(List<Document> documents) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial():
        return initial();
      case DocumentsListLoaded():
        return loaded(_that.documents);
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
    TResult? Function(List<Document> documents)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case DocumentsListInitial() when initial != null:
        return initial();
      case DocumentsListLoaded() when loaded != null:
        return loaded(_that.documents);
      case _:
        return null;
    }
  }
}

/// @nodoc

class DocumentsListInitial implements DocumentsListState {
  const DocumentsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DocumentsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DocumentsListState.initial()';
  }
}

/// @nodoc

class DocumentsListLoaded implements DocumentsListState {
  const DocumentsListLoaded(final List<Document> documents)
      : _documents = documents;

  final List<Document> _documents;
  List<Document> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  /// Create a copy of DocumentsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DocumentsListLoadedCopyWith<DocumentsListLoaded> get copyWith =>
      _$DocumentsListLoadedCopyWithImpl<DocumentsListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DocumentsListLoaded &&
            const DeepCollectionEquality()
                .equals(other._documents, _documents));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_documents));

  @override
  String toString() {
    return 'DocumentsListState.loaded(documents: $documents)';
  }
}

/// @nodoc
abstract mixin class $DocumentsListLoadedCopyWith<$Res>
    implements $DocumentsListStateCopyWith<$Res> {
  factory $DocumentsListLoadedCopyWith(
          DocumentsListLoaded value, $Res Function(DocumentsListLoaded) _then) =
      _$DocumentsListLoadedCopyWithImpl;
  @useResult
  $Res call({List<Document> documents});
}

/// @nodoc
class _$DocumentsListLoadedCopyWithImpl<$Res>
    implements $DocumentsListLoadedCopyWith<$Res> {
  _$DocumentsListLoadedCopyWithImpl(this._self, this._then);

  final DocumentsListLoaded _self;
  final $Res Function(DocumentsListLoaded) _then;

  /// Create a copy of DocumentsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? documents = null,
  }) {
    return _then(DocumentsListLoaded(
      null == documents
          ? _self._documents
          : documents // ignore: cast_nullable_to_non_nullable
              as List<Document>,
    ));
  }
}

// dart format on
