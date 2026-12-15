// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'organization_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrganizationSummary {
  String get id;
  String get name;
  String get taxId;

  /// Create a copy of OrganizationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrganizationSummaryCopyWith<OrganizationSummary> get copyWith =>
      _$OrganizationSummaryCopyWithImpl<OrganizationSummary>(
          this as OrganizationSummary, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrganizationSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.taxId, taxId) || other.taxId == taxId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, taxId);

  @override
  String toString() {
    return 'OrganizationSummary(id: $id, name: $name, taxId: $taxId)';
  }
}

/// @nodoc
abstract mixin class $OrganizationSummaryCopyWith<$Res> {
  factory $OrganizationSummaryCopyWith(
          OrganizationSummary value, $Res Function(OrganizationSummary) _then) =
      _$OrganizationSummaryCopyWithImpl;
  @useResult
  $Res call({String id, String name, String taxId});
}

/// @nodoc
class _$OrganizationSummaryCopyWithImpl<$Res>
    implements $OrganizationSummaryCopyWith<$Res> {
  _$OrganizationSummaryCopyWithImpl(this._self, this._then);

  final OrganizationSummary _self;
  final $Res Function(OrganizationSummary) _then;

  /// Create a copy of OrganizationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? taxId = null,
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
      taxId: null == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [OrganizationSummary].
extension OrganizationSummaryPatterns on OrganizationSummary {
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
    TResult Function(_OrganizationSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary() when $default != null:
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
    TResult Function(_OrganizationSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary():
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
    TResult? Function(_OrganizationSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary() when $default != null:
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
    TResult Function(String id, String name, String taxId)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary() when $default != null:
        return $default(_that.id, _that.name, _that.taxId);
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
    TResult Function(String id, String name, String taxId) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary():
        return $default(_that.id, _that.name, _that.taxId);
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
    TResult? Function(String id, String name, String taxId)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationSummary() when $default != null:
        return $default(_that.id, _that.name, _that.taxId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OrganizationSummary implements OrganizationSummary {
  const _OrganizationSummary(
      {required this.id, required this.name, required this.taxId});

  @override
  final String id;
  @override
  final String name;
  @override
  final String taxId;

  /// Create a copy of OrganizationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OrganizationSummaryCopyWith<_OrganizationSummary> get copyWith =>
      __$OrganizationSummaryCopyWithImpl<_OrganizationSummary>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OrganizationSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.taxId, taxId) || other.taxId == taxId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, taxId);

  @override
  String toString() {
    return 'OrganizationSummary(id: $id, name: $name, taxId: $taxId)';
  }
}

/// @nodoc
abstract mixin class _$OrganizationSummaryCopyWith<$Res>
    implements $OrganizationSummaryCopyWith<$Res> {
  factory _$OrganizationSummaryCopyWith(_OrganizationSummary value,
          $Res Function(_OrganizationSummary) _then) =
      __$OrganizationSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String taxId});
}

/// @nodoc
class __$OrganizationSummaryCopyWithImpl<$Res>
    implements _$OrganizationSummaryCopyWith<$Res> {
  __$OrganizationSummaryCopyWithImpl(this._self, this._then);

  final _OrganizationSummary _self;
  final $Res Function(_OrganizationSummary) _then;

  /// Create a copy of OrganizationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? taxId = null,
  }) {
    return _then(_OrganizationSummary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      taxId: null == taxId
          ? _self.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
