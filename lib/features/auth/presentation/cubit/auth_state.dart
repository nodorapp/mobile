import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.success(AuthUser user) = AuthSuccess;
  const factory AuthState.failure(AppFailure failure) = AuthFailureState;
}
