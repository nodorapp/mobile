// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'billing_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BillingState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BillingState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BillingState()';
  }
}

/// @nodoc
class $BillingStateCopyWith<$Res> {
  $BillingStateCopyWith(BillingState _, $Res Function(BillingState) __);
}

/// Adds pattern-matching-related methods to [BillingState].
extension BillingStatePatterns on BillingState {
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
    TResult Function(BillingInitial value)? initial,
    TResult Function(BillingLoading value)? loading,
    TResult Function(BillingLoaded value)? loaded,
    TResult Function(BillingFailureState value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial() when initial != null:
        return initial(_that);
      case BillingLoading() when loading != null:
        return loading(_that);
      case BillingLoaded() when loaded != null:
        return loaded(_that);
      case BillingFailureState() when failure != null:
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
    required TResult Function(BillingInitial value) initial,
    required TResult Function(BillingLoading value) loading,
    required TResult Function(BillingLoaded value) loaded,
    required TResult Function(BillingFailureState value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial():
        return initial(_that);
      case BillingLoading():
        return loading(_that);
      case BillingLoaded():
        return loaded(_that);
      case BillingFailureState():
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
    TResult? Function(BillingInitial value)? initial,
    TResult? Function(BillingLoading value)? loading,
    TResult? Function(BillingLoaded value)? loaded,
    TResult? Function(BillingFailureState value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial() when initial != null:
        return initial(_that);
      case BillingLoading() when loading != null:
        return loading(_that);
      case BillingLoaded() when loaded != null:
        return loaded(_that);
      case BillingFailureState() when failure != null:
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
    TResult Function(Subscription subscription, Plan? currentPlan,
            List<Plan> plans, bool isOwner)?
        loaded,
    TResult Function(AppFailure failure)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial() when initial != null:
        return initial();
      case BillingLoading() when loading != null:
        return loading();
      case BillingLoaded() when loaded != null:
        return loaded(
            _that.subscription, _that.currentPlan, _that.plans, _that.isOwner);
      case BillingFailureState() when failure != null:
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
    required TResult Function(Subscription subscription, Plan? currentPlan,
            List<Plan> plans, bool isOwner)
        loaded,
    required TResult Function(AppFailure failure) failure,
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial():
        return initial();
      case BillingLoading():
        return loading();
      case BillingLoaded():
        return loaded(
            _that.subscription, _that.currentPlan, _that.plans, _that.isOwner);
      case BillingFailureState():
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
    TResult? Function(Subscription subscription, Plan? currentPlan,
            List<Plan> plans, bool isOwner)?
        loaded,
    TResult? Function(AppFailure failure)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case BillingInitial() when initial != null:
        return initial();
      case BillingLoading() when loading != null:
        return loading();
      case BillingLoaded() when loaded != null:
        return loaded(
            _that.subscription, _that.currentPlan, _that.plans, _that.isOwner);
      case BillingFailureState() when failure != null:
        return failure(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class BillingInitial implements BillingState {
  const BillingInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BillingInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BillingState.initial()';
  }
}

/// @nodoc

class BillingLoading implements BillingState {
  const BillingLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BillingLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BillingState.loading()';
  }
}

/// @nodoc

class BillingLoaded implements BillingState {
  const BillingLoaded(
      {required this.subscription,
      this.currentPlan,
      required final List<Plan> plans,
      required this.isOwner})
      : _plans = plans;

  final Subscription subscription;
  final Plan? currentPlan;
  final List<Plan> _plans;
  List<Plan> get plans {
    if (_plans is EqualUnmodifiableListView) return _plans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_plans);
  }

  final bool isOwner;

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BillingLoadedCopyWith<BillingLoaded> get copyWith =>
      _$BillingLoadedCopyWithImpl<BillingLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BillingLoaded &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription) &&
            (identical(other.currentPlan, currentPlan) ||
                other.currentPlan == currentPlan) &&
            const DeepCollectionEquality().equals(other._plans, _plans) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscription, currentPlan,
      const DeepCollectionEquality().hash(_plans), isOwner);

  @override
  String toString() {
    return 'BillingState.loaded(subscription: $subscription, currentPlan: $currentPlan, plans: $plans, isOwner: $isOwner)';
  }
}

/// @nodoc
abstract mixin class $BillingLoadedCopyWith<$Res>
    implements $BillingStateCopyWith<$Res> {
  factory $BillingLoadedCopyWith(
          BillingLoaded value, $Res Function(BillingLoaded) _then) =
      _$BillingLoadedCopyWithImpl;
  @useResult
  $Res call(
      {Subscription subscription,
      Plan? currentPlan,
      List<Plan> plans,
      bool isOwner});

  $SubscriptionCopyWith<$Res> get subscription;
  $PlanCopyWith<$Res>? get currentPlan;
}

/// @nodoc
class _$BillingLoadedCopyWithImpl<$Res>
    implements $BillingLoadedCopyWith<$Res> {
  _$BillingLoadedCopyWithImpl(this._self, this._then);

  final BillingLoaded _self;
  final $Res Function(BillingLoaded) _then;

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscription = null,
    Object? currentPlan = freezed,
    Object? plans = null,
    Object? isOwner = null,
  }) {
    return _then(BillingLoaded(
      subscription: null == subscription
          ? _self.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as Subscription,
      currentPlan: freezed == currentPlan
          ? _self.currentPlan
          : currentPlan // ignore: cast_nullable_to_non_nullable
              as Plan?,
      plans: null == plans
          ? _self._plans
          : plans // ignore: cast_nullable_to_non_nullable
              as List<Plan>,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCopyWith<$Res> get subscription {
    return $SubscriptionCopyWith<$Res>(_self.subscription, (value) {
      return _then(_self.copyWith(subscription: value));
    });
  }

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlanCopyWith<$Res>? get currentPlan {
    if (_self.currentPlan == null) {
      return null;
    }

    return $PlanCopyWith<$Res>(_self.currentPlan!, (value) {
      return _then(_self.copyWith(currentPlan: value));
    });
  }
}

/// @nodoc

class BillingFailureState implements BillingState {
  const BillingFailureState(this.failure);

  final AppFailure failure;

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BillingFailureStateCopyWith<BillingFailureState> get copyWith =>
      _$BillingFailureStateCopyWithImpl<BillingFailureState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BillingFailureState &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'BillingState.failure(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $BillingFailureStateCopyWith<$Res>
    implements $BillingStateCopyWith<$Res> {
  factory $BillingFailureStateCopyWith(
          BillingFailureState value, $Res Function(BillingFailureState) _then) =
      _$BillingFailureStateCopyWithImpl;
  @useResult
  $Res call({AppFailure failure});

  $AppFailureCopyWith<$Res> get failure;
}

/// @nodoc
class _$BillingFailureStateCopyWithImpl<$Res>
    implements $BillingFailureStateCopyWith<$Res> {
  _$BillingFailureStateCopyWithImpl(this._self, this._then);

  final BillingFailureState _self;
  final $Res Function(BillingFailureState) _then;

  /// Create a copy of BillingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(BillingFailureState(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AppFailure,
    ));
  }

  /// Create a copy of BillingState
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
