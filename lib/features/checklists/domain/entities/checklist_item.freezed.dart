// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistItem {
  String get id;
  String get checklistId;
  String get concept;
  bool? get passes;
  String? get comment;

  /// Create a copy of ChecklistItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistItemCopyWith<ChecklistItem> get copyWith =>
      _$ChecklistItemCopyWithImpl<ChecklistItem>(
          this as ChecklistItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.checklistId, checklistId) ||
                other.checklistId == checklistId) &&
            (identical(other.concept, concept) || other.concept == concept) &&
            (identical(other.passes, passes) || other.passes == passes) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, checklistId, concept, passes, comment);

  @override
  String toString() {
    return 'ChecklistItem(id: $id, checklistId: $checklistId, concept: $concept, passes: $passes, comment: $comment)';
  }
}

/// @nodoc
abstract mixin class $ChecklistItemCopyWith<$Res> {
  factory $ChecklistItemCopyWith(
          ChecklistItem value, $Res Function(ChecklistItem) _then) =
      _$ChecklistItemCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String checklistId,
      String concept,
      bool? passes,
      String? comment});
}

/// @nodoc
class _$ChecklistItemCopyWithImpl<$Res>
    implements $ChecklistItemCopyWith<$Res> {
  _$ChecklistItemCopyWithImpl(this._self, this._then);

  final ChecklistItem _self;
  final $Res Function(ChecklistItem) _then;

  /// Create a copy of ChecklistItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? checklistId = null,
    Object? concept = null,
    Object? passes = freezed,
    Object? comment = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      checklistId: null == checklistId
          ? _self.checklistId
          : checklistId // ignore: cast_nullable_to_non_nullable
              as String,
      concept: null == concept
          ? _self.concept
          : concept // ignore: cast_nullable_to_non_nullable
              as String,
      passes: freezed == passes
          ? _self.passes
          : passes // ignore: cast_nullable_to_non_nullable
              as bool?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChecklistItem].
extension ChecklistItemPatterns on ChecklistItem {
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
    TResult Function(_ChecklistItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem() when $default != null:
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
    TResult Function(_ChecklistItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem():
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
    TResult? Function(_ChecklistItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem() when $default != null:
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
    TResult Function(String id, String checklistId, String concept,
            bool? passes, String? comment)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem() when $default != null:
        return $default(_that.id, _that.checklistId, _that.concept,
            _that.passes, _that.comment);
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
    TResult Function(String id, String checklistId, String concept,
            bool? passes, String? comment)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem():
        return $default(_that.id, _that.checklistId, _that.concept,
            _that.passes, _that.comment);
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
    TResult? Function(String id, String checklistId, String concept,
            bool? passes, String? comment)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistItem() when $default != null:
        return $default(_that.id, _that.checklistId, _that.concept,
            _that.passes, _that.comment);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ChecklistItem implements ChecklistItem {
  const _ChecklistItem(
      {required this.id,
      required this.checklistId,
      required this.concept,
      this.passes,
      this.comment});

  @override
  final String id;
  @override
  final String checklistId;
  @override
  final String concept;
  @override
  final bool? passes;
  @override
  final String? comment;

  /// Create a copy of ChecklistItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChecklistItemCopyWith<_ChecklistItem> get copyWith =>
      __$ChecklistItemCopyWithImpl<_ChecklistItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChecklistItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.checklistId, checklistId) ||
                other.checklistId == checklistId) &&
            (identical(other.concept, concept) || other.concept == concept) &&
            (identical(other.passes, passes) || other.passes == passes) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, checklistId, concept, passes, comment);

  @override
  String toString() {
    return 'ChecklistItem(id: $id, checklistId: $checklistId, concept: $concept, passes: $passes, comment: $comment)';
  }
}

/// @nodoc
abstract mixin class _$ChecklistItemCopyWith<$Res>
    implements $ChecklistItemCopyWith<$Res> {
  factory _$ChecklistItemCopyWith(
          _ChecklistItem value, $Res Function(_ChecklistItem) _then) =
      __$ChecklistItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String checklistId,
      String concept,
      bool? passes,
      String? comment});
}

/// @nodoc
class __$ChecklistItemCopyWithImpl<$Res>
    implements _$ChecklistItemCopyWith<$Res> {
  __$ChecklistItemCopyWithImpl(this._self, this._then);

  final _ChecklistItem _self;
  final $Res Function(_ChecklistItem) _then;

  /// Create a copy of ChecklistItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? checklistId = null,
    Object? concept = null,
    Object? passes = freezed,
    Object? comment = freezed,
  }) {
    return _then(_ChecklistItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      checklistId: null == checklistId
          ? _self.checklistId
          : checklistId // ignore: cast_nullable_to_non_nullable
              as String,
      concept: null == concept
          ? _self.concept
          : concept // ignore: cast_nullable_to_non_nullable
              as String,
      passes: freezed == passes
          ? _self.passes
          : passes // ignore: cast_nullable_to_non_nullable
              as bool?,
      comment: freezed == comment
          ? _self.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
