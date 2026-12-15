// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plan {
  String get id;
  String get slug;
  String get name;
  int get monthlyPriceCents;
  int? get annualPriceCents;
  int? get projectsLimit;
  int? get usersLimit;
  int? get storageLimitGb;
  int? get photoLimit;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlanCopyWith<Plan> get copyWith =>
      _$PlanCopyWithImpl<Plan>(this as Plan, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Plan &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.monthlyPriceCents, monthlyPriceCents) ||
                other.monthlyPriceCents == monthlyPriceCents) &&
            (identical(other.annualPriceCents, annualPriceCents) ||
                other.annualPriceCents == annualPriceCents) &&
            (identical(other.projectsLimit, projectsLimit) ||
                other.projectsLimit == projectsLimit) &&
            (identical(other.usersLimit, usersLimit) ||
                other.usersLimit == usersLimit) &&
            (identical(other.storageLimitGb, storageLimitGb) ||
                other.storageLimitGb == storageLimitGb) &&
            (identical(other.photoLimit, photoLimit) ||
                other.photoLimit == photoLimit));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      slug,
      name,
      monthlyPriceCents,
      annualPriceCents,
      projectsLimit,
      usersLimit,
      storageLimitGb,
      photoLimit);

  @override
  String toString() {
    return 'Plan(id: $id, slug: $slug, name: $name, monthlyPriceCents: $monthlyPriceCents, annualPriceCents: $annualPriceCents, projectsLimit: $projectsLimit, usersLimit: $usersLimit, storageLimitGb: $storageLimitGb, photoLimit: $photoLimit)';
  }
}

/// @nodoc
abstract mixin class $PlanCopyWith<$Res> {
  factory $PlanCopyWith(Plan value, $Res Function(Plan) _then) =
      _$PlanCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String slug,
      String name,
      int monthlyPriceCents,
      int? annualPriceCents,
      int? projectsLimit,
      int? usersLimit,
      int? storageLimitGb,
      int? photoLimit});
}

/// @nodoc
class _$PlanCopyWithImpl<$Res> implements $PlanCopyWith<$Res> {
  _$PlanCopyWithImpl(this._self, this._then);

  final Plan _self;
  final $Res Function(Plan) _then;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? slug = null,
    Object? name = null,
    Object? monthlyPriceCents = null,
    Object? annualPriceCents = freezed,
    Object? projectsLimit = freezed,
    Object? usersLimit = freezed,
    Object? storageLimitGb = freezed,
    Object? photoLimit = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      slug: null == slug
          ? _self.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyPriceCents: null == monthlyPriceCents
          ? _self.monthlyPriceCents
          : monthlyPriceCents // ignore: cast_nullable_to_non_nullable
              as int,
      annualPriceCents: freezed == annualPriceCents
          ? _self.annualPriceCents
          : annualPriceCents // ignore: cast_nullable_to_non_nullable
              as int?,
      projectsLimit: freezed == projectsLimit
          ? _self.projectsLimit
          : projectsLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      usersLimit: freezed == usersLimit
          ? _self.usersLimit
          : usersLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      storageLimitGb: freezed == storageLimitGb
          ? _self.storageLimitGb
          : storageLimitGb // ignore: cast_nullable_to_non_nullable
              as int?,
      photoLimit: freezed == photoLimit
          ? _self.photoLimit
          : photoLimit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Plan].
extension PlanPatterns on Plan {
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
    TResult Function(_Plan value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Plan() when $default != null:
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
    TResult Function(_Plan value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plan():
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
    TResult? Function(_Plan value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plan() when $default != null:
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
            String id,
            String slug,
            String name,
            int monthlyPriceCents,
            int? annualPriceCents,
            int? projectsLimit,
            int? usersLimit,
            int? storageLimitGb,
            int? photoLimit)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Plan() when $default != null:
        return $default(
            _that.id,
            _that.slug,
            _that.name,
            _that.monthlyPriceCents,
            _that.annualPriceCents,
            _that.projectsLimit,
            _that.usersLimit,
            _that.storageLimitGb,
            _that.photoLimit);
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
            String id,
            String slug,
            String name,
            int monthlyPriceCents,
            int? annualPriceCents,
            int? projectsLimit,
            int? usersLimit,
            int? storageLimitGb,
            int? photoLimit)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plan():
        return $default(
            _that.id,
            _that.slug,
            _that.name,
            _that.monthlyPriceCents,
            _that.annualPriceCents,
            _that.projectsLimit,
            _that.usersLimit,
            _that.storageLimitGb,
            _that.photoLimit);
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
            String id,
            String slug,
            String name,
            int monthlyPriceCents,
            int? annualPriceCents,
            int? projectsLimit,
            int? usersLimit,
            int? storageLimitGb,
            int? photoLimit)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plan() when $default != null:
        return $default(
            _that.id,
            _that.slug,
            _that.name,
            _that.monthlyPriceCents,
            _that.annualPriceCents,
            _that.projectsLimit,
            _that.usersLimit,
            _that.storageLimitGb,
            _that.photoLimit);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Plan implements Plan {
  const _Plan(
      {required this.id,
      required this.slug,
      required this.name,
      required this.monthlyPriceCents,
      this.annualPriceCents,
      this.projectsLimit,
      this.usersLimit,
      this.storageLimitGb,
      this.photoLimit});

  @override
  final String id;
  @override
  final String slug;
  @override
  final String name;
  @override
  final int monthlyPriceCents;
  @override
  final int? annualPriceCents;
  @override
  final int? projectsLimit;
  @override
  final int? usersLimit;
  @override
  final int? storageLimitGb;
  @override
  final int? photoLimit;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlanCopyWith<_Plan> get copyWith =>
      __$PlanCopyWithImpl<_Plan>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Plan &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.monthlyPriceCents, monthlyPriceCents) ||
                other.monthlyPriceCents == monthlyPriceCents) &&
            (identical(other.annualPriceCents, annualPriceCents) ||
                other.annualPriceCents == annualPriceCents) &&
            (identical(other.projectsLimit, projectsLimit) ||
                other.projectsLimit == projectsLimit) &&
            (identical(other.usersLimit, usersLimit) ||
                other.usersLimit == usersLimit) &&
            (identical(other.storageLimitGb, storageLimitGb) ||
                other.storageLimitGb == storageLimitGb) &&
            (identical(other.photoLimit, photoLimit) ||
                other.photoLimit == photoLimit));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      slug,
      name,
      monthlyPriceCents,
      annualPriceCents,
      projectsLimit,
      usersLimit,
      storageLimitGb,
      photoLimit);

  @override
  String toString() {
    return 'Plan(id: $id, slug: $slug, name: $name, monthlyPriceCents: $monthlyPriceCents, annualPriceCents: $annualPriceCents, projectsLimit: $projectsLimit, usersLimit: $usersLimit, storageLimitGb: $storageLimitGb, photoLimit: $photoLimit)';
  }
}

/// @nodoc
abstract mixin class _$PlanCopyWith<$Res> implements $PlanCopyWith<$Res> {
  factory _$PlanCopyWith(_Plan value, $Res Function(_Plan) _then) =
      __$PlanCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String slug,
      String name,
      int monthlyPriceCents,
      int? annualPriceCents,
      int? projectsLimit,
      int? usersLimit,
      int? storageLimitGb,
      int? photoLimit});
}

/// @nodoc
class __$PlanCopyWithImpl<$Res> implements _$PlanCopyWith<$Res> {
  __$PlanCopyWithImpl(this._self, this._then);

  final _Plan _self;
  final $Res Function(_Plan) _then;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? slug = null,
    Object? name = null,
    Object? monthlyPriceCents = null,
    Object? annualPriceCents = freezed,
    Object? projectsLimit = freezed,
    Object? usersLimit = freezed,
    Object? storageLimitGb = freezed,
    Object? photoLimit = freezed,
  }) {
    return _then(_Plan(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      slug: null == slug
          ? _self.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      monthlyPriceCents: null == monthlyPriceCents
          ? _self.monthlyPriceCents
          : monthlyPriceCents // ignore: cast_nullable_to_non_nullable
              as int,
      annualPriceCents: freezed == annualPriceCents
          ? _self.annualPriceCents
          : annualPriceCents // ignore: cast_nullable_to_non_nullable
              as int?,
      projectsLimit: freezed == projectsLimit
          ? _self.projectsLimit
          : projectsLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      usersLimit: freezed == usersLimit
          ? _self.usersLimit
          : usersLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      storageLimitGb: freezed == storageLimitGb
          ? _self.storageLimitGb
          : storageLimitGb // ignore: cast_nullable_to_non_nullable
              as int?,
      photoLimit: freezed == photoLimit
          ? _self.photoLimit
          : photoLimit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
