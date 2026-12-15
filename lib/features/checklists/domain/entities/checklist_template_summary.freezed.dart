// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_template_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistTemplateSummary {
  String get id;
  String get name;
  bool get isMaster;
  String? get norm;

  /// Create a copy of ChecklistTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChecklistTemplateSummaryCopyWith<ChecklistTemplateSummary> get copyWith =>
      _$ChecklistTemplateSummaryCopyWithImpl<ChecklistTemplateSummary>(
          this as ChecklistTemplateSummary, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChecklistTemplateSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isMaster, isMaster) ||
                other.isMaster == isMaster) &&
            (identical(other.norm, norm) || other.norm == norm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isMaster, norm);

  @override
  String toString() {
    return 'ChecklistTemplateSummary(id: $id, name: $name, isMaster: $isMaster, norm: $norm)';
  }
}

/// @nodoc
abstract mixin class $ChecklistTemplateSummaryCopyWith<$Res> {
  factory $ChecklistTemplateSummaryCopyWith(ChecklistTemplateSummary value,
          $Res Function(ChecklistTemplateSummary) _then) =
      _$ChecklistTemplateSummaryCopyWithImpl;
  @useResult
  $Res call({String id, String name, bool isMaster, String? norm});
}

/// @nodoc
class _$ChecklistTemplateSummaryCopyWithImpl<$Res>
    implements $ChecklistTemplateSummaryCopyWith<$Res> {
  _$ChecklistTemplateSummaryCopyWithImpl(this._self, this._then);

  final ChecklistTemplateSummary _self;
  final $Res Function(ChecklistTemplateSummary) _then;

  /// Create a copy of ChecklistTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isMaster = null,
    Object? norm = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isMaster: null == isMaster
          ? _self.isMaster
          : isMaster // ignore: cast_nullable_to_non_nullable
              as bool,
      norm: freezed == norm
          ? _self.norm
          : norm // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChecklistTemplateSummary].
extension ChecklistTemplateSummaryPatterns on ChecklistTemplateSummary {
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
    TResult Function(_ChecklistTemplateSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary() when $default != null:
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
    TResult Function(_ChecklistTemplateSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary():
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
    TResult? Function(_ChecklistTemplateSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary() when $default != null:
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
    TResult Function(String id, String name, bool isMaster, String? norm)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary() when $default != null:
        return $default(_that.id, _that.name, _that.isMaster, _that.norm);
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
    TResult Function(String id, String name, bool isMaster, String? norm)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary():
        return $default(_that.id, _that.name, _that.isMaster, _that.norm);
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
    TResult? Function(String id, String name, bool isMaster, String? norm)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChecklistTemplateSummary() when $default != null:
        return $default(_that.id, _that.name, _that.isMaster, _that.norm);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ChecklistTemplateSummary implements ChecklistTemplateSummary {
  const _ChecklistTemplateSummary(
      {required this.id,
      required this.name,
      required this.isMaster,
      this.norm});

  @override
  final String id;
  @override
  final String name;
  @override
  final bool isMaster;
  @override
  final String? norm;

  /// Create a copy of ChecklistTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChecklistTemplateSummaryCopyWith<_ChecklistTemplateSummary> get copyWith =>
      __$ChecklistTemplateSummaryCopyWithImpl<_ChecklistTemplateSummary>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChecklistTemplateSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isMaster, isMaster) ||
                other.isMaster == isMaster) &&
            (identical(other.norm, norm) || other.norm == norm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, isMaster, norm);

  @override
  String toString() {
    return 'ChecklistTemplateSummary(id: $id, name: $name, isMaster: $isMaster, norm: $norm)';
  }
}

/// @nodoc
abstract mixin class _$ChecklistTemplateSummaryCopyWith<$Res>
    implements $ChecklistTemplateSummaryCopyWith<$Res> {
  factory _$ChecklistTemplateSummaryCopyWith(_ChecklistTemplateSummary value,
          $Res Function(_ChecklistTemplateSummary) _then) =
      __$ChecklistTemplateSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, bool isMaster, String? norm});
}

/// @nodoc
class __$ChecklistTemplateSummaryCopyWithImpl<$Res>
    implements _$ChecklistTemplateSummaryCopyWith<$Res> {
  __$ChecklistTemplateSummaryCopyWithImpl(this._self, this._then);

  final _ChecklistTemplateSummary _self;
  final $Res Function(_ChecklistTemplateSummary) _then;

  /// Create a copy of ChecklistTemplateSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isMaster = null,
    Object? norm = freezed,
  }) {
    return _then(_ChecklistTemplateSummary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isMaster: null == isMaster
          ? _self.isMaster
          : isMaster // ignore: cast_nullable_to_non_nullable
              as bool,
      norm: freezed == norm
          ? _self.norm
          : norm // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
