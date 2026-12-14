import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/domain/domain.dart';
import 'package:nodorap/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Drives the Google sign-in and sign-out UI. Shared app-wide (there is
/// only ever one auth session) rather than scoped per screen — login and
/// logout are two calls on the same cubit, used from different screens.
@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState.initial());

  final AuthRepository _repository;

  Future<void> signInWithGoogle() async {
    emit(const AuthState.loading());

    final result = await _repository.signInWithGoogle();
    result.when(
      success: (user) => emit(AuthState.success(user)),
      failure: (failure) => emit(AuthState.failure(failure)),
    );
  }

  Future<void> logout() async {
    emit(const AuthState.loading());

    final result = await _repository.logout();
    result.when(
      success: (_) => emit(const AuthState.initial()),
      failure: (failure) => emit(AuthState.failure(failure)),
    );
  }
}
