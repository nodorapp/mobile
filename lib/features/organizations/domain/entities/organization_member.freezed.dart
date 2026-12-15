// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'organization_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrganizationMember {
  String get userId;
  String get email;
  String get name;
  String get roleId;
  String get roleName;
  bool get isOwner;

  /// Create a copy of OrganizationMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrganizationMemberCopyWith<OrganizationMember> get copyWith =>
      _$OrganizationMemberCopyWithImpl<OrganizationMember>(
          this as OrganizationMember, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrganizationMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, email, name, roleId, roleName, isOwner);

  @override
  String toString() {
    return 'OrganizationMember(userId: $userId, email: $email, name: $name, roleId: $roleId, roleName: $roleName, isOwner: $isOwner)';
  }
}

/// @nodoc
abstract mixin class $OrganizationMemberCopyWith<$Res> {
  factory $OrganizationMemberCopyWith(
          OrganizationMember value, $Res Function(OrganizationMember) _then) =
      _$OrganizationMemberCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String email,
      String name,
      String roleId,
      String roleName,
      bool isOwner});
}

/// @nodoc
class _$OrganizationMemberCopyWithImpl<$Res>
    implements $OrganizationMemberCopyWith<$Res> {
  _$OrganizationMemberCopyWithImpl(this._self, this._then);

  final OrganizationMember _self;
  final $Res Function(OrganizationMember) _then;

  /// Create a copy of OrganizationMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? name = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? isOwner = null,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      roleId: null == roleId
          ? _self.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String,
      roleName: null == roleName
          ? _self.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [OrganizationMember].
extension OrganizationMemberPatterns on OrganizationMember {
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
    TResult Function(_OrganizationMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember() when $default != null:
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
    TResult Function(_OrganizationMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember():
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
    TResult? Function(_OrganizationMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember() when $default != null:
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
    TResult Function(String userId, String email, String name, String roleId,
            String roleName, bool isOwner)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember() when $default != null:
        return $default(_that.userId, _that.email, _that.name, _that.roleId,
            _that.roleName, _that.isOwner);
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
    TResult Function(String userId, String email, String name, String roleId,
            String roleName, bool isOwner)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember():
        return $default(_that.userId, _that.email, _that.name, _that.roleId,
            _that.roleName, _that.isOwner);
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
    TResult? Function(String userId, String email, String name, String roleId,
            String roleName, bool isOwner)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrganizationMember() when $default != null:
        return $default(_that.userId, _that.email, _that.name, _that.roleId,
            _that.roleName, _that.isOwner);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OrganizationMember implements OrganizationMember {
  const _OrganizationMember(
      {required this.userId,
      required this.email,
      required this.name,
      required this.roleId,
      required this.roleName,
      required this.isOwner});

  @override
  final String userId;
  @override
  final String email;
  @override
  final String name;
  @override
  final String roleId;
  @override
  final String roleName;
  @override
  final bool isOwner;

  /// Create a copy of OrganizationMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OrganizationMemberCopyWith<_OrganizationMember> get copyWith =>
      __$OrganizationMemberCopyWithImpl<_OrganizationMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OrganizationMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, email, name, roleId, roleName, isOwner);

  @override
  String toString() {
    return 'OrganizationMember(userId: $userId, email: $email, name: $name, roleId: $roleId, roleName: $roleName, isOwner: $isOwner)';
  }
}

/// @nodoc
abstract mixin class _$OrganizationMemberCopyWith<$Res>
    implements $OrganizationMemberCopyWith<$Res> {
  factory _$OrganizationMemberCopyWith(
          _OrganizationMember value, $Res Function(_OrganizationMember) _then) =
      __$OrganizationMemberCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String email,
      String name,
      String roleId,
      String roleName,
      bool isOwner});
}

/// @nodoc
class __$OrganizationMemberCopyWithImpl<$Res>
    implements _$OrganizationMemberCopyWith<$Res> {
  __$OrganizationMemberCopyWithImpl(this._self, this._then);

  final _OrganizationMember _self;
  final $Res Function(_OrganizationMember) _then;

  /// Create a copy of OrganizationMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? name = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? isOwner = null,
  }) {
    return _then(_OrganizationMember(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      roleId: null == roleId
          ? _self.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String,
      roleName: null == roleName
          ? _self.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
