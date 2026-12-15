// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectMember {
  String get userId;
  String get email;
  String get name;
  String get organizationId;
  String get roleId;
  String get roleName;
  bool get isActive;

  /// Create a copy of ProjectMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProjectMemberCopyWith<ProjectMember> get copyWith =>
      _$ProjectMemberCopyWithImpl<ProjectMember>(
          this as ProjectMember, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProjectMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, email, name,
      organizationId, roleId, roleName, isActive);

  @override
  String toString() {
    return 'ProjectMember(userId: $userId, email: $email, name: $name, organizationId: $organizationId, roleId: $roleId, roleName: $roleName, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $ProjectMemberCopyWith<$Res> {
  factory $ProjectMemberCopyWith(
          ProjectMember value, $Res Function(ProjectMember) _then) =
      _$ProjectMemberCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String email,
      String name,
      String organizationId,
      String roleId,
      String roleName,
      bool isActive});
}

/// @nodoc
class _$ProjectMemberCopyWithImpl<$Res>
    implements $ProjectMemberCopyWith<$Res> {
  _$ProjectMemberCopyWithImpl(this._self, this._then);

  final ProjectMember _self;
  final $Res Function(ProjectMember) _then;

  /// Create a copy of ProjectMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? name = null,
    Object? organizationId = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? isActive = null,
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
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      roleId: null == roleId
          ? _self.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String,
      roleName: null == roleName
          ? _self.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProjectMember].
extension ProjectMemberPatterns on ProjectMember {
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
    TResult Function(_ProjectMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectMember() when $default != null:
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
    TResult Function(_ProjectMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectMember():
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
    TResult? Function(_ProjectMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectMember() when $default != null:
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
            String userId,
            String email,
            String name,
            String organizationId,
            String roleId,
            String roleName,
            bool isActive)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProjectMember() when $default != null:
        return $default(_that.userId, _that.email, _that.name,
            _that.organizationId, _that.roleId, _that.roleName, _that.isActive);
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
            String userId,
            String email,
            String name,
            String organizationId,
            String roleId,
            String roleName,
            bool isActive)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectMember():
        return $default(_that.userId, _that.email, _that.name,
            _that.organizationId, _that.roleId, _that.roleName, _that.isActive);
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
            String userId,
            String email,
            String name,
            String organizationId,
            String roleId,
            String roleName,
            bool isActive)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProjectMember() when $default != null:
        return $default(_that.userId, _that.email, _that.name,
            _that.organizationId, _that.roleId, _that.roleName, _that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ProjectMember implements ProjectMember {
  const _ProjectMember(
      {required this.userId,
      required this.email,
      required this.name,
      required this.organizationId,
      required this.roleId,
      required this.roleName,
      required this.isActive});

  @override
  final String userId;
  @override
  final String email;
  @override
  final String name;
  @override
  final String organizationId;
  @override
  final String roleId;
  @override
  final String roleName;
  @override
  final bool isActive;

  /// Create a copy of ProjectMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProjectMemberCopyWith<_ProjectMember> get copyWith =>
      __$ProjectMemberCopyWithImpl<_ProjectMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProjectMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, email, name,
      organizationId, roleId, roleName, isActive);

  @override
  String toString() {
    return 'ProjectMember(userId: $userId, email: $email, name: $name, organizationId: $organizationId, roleId: $roleId, roleName: $roleName, isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class _$ProjectMemberCopyWith<$Res>
    implements $ProjectMemberCopyWith<$Res> {
  factory _$ProjectMemberCopyWith(
          _ProjectMember value, $Res Function(_ProjectMember) _then) =
      __$ProjectMemberCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String email,
      String name,
      String organizationId,
      String roleId,
      String roleName,
      bool isActive});
}

/// @nodoc
class __$ProjectMemberCopyWithImpl<$Res>
    implements _$ProjectMemberCopyWith<$Res> {
  __$ProjectMemberCopyWithImpl(this._self, this._then);

  final _ProjectMember _self;
  final $Res Function(_ProjectMember) _then;

  /// Create a copy of ProjectMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? email = null,
    Object? name = null,
    Object? organizationId = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? isActive = null,
  }) {
    return _then(_ProjectMember(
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
      organizationId: null == organizationId
          ? _self.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      roleId: null == roleId
          ? _self.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as String,
      roleName: null == roleName
          ? _self.roleName
          : roleName // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
