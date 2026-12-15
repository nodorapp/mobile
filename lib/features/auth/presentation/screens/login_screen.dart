import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BlocConsumer<AuthCubit, AuthState>(
            bloc: getIt<AuthCubit>(),
            listener: (context, state) {
              state.whenOrNull(
                failure: (failure) {
                  // A cancelled sign-in (user backed out of the Google
                  // picker) isn't an error — nothing to tell them.
                  if (failure is CancelledFailure) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(failure.message)),
                  );
                },
              );
            },
            builder: (context, state) {
              final isLoading = state is AuthLoading;

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.loginWelcomeTitle,
                    style: context.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  AppPrimaryButton(
                    label: context.l10n.loginSignInWithGoogle,
                    icon: Icons.login,
                    isLoading: isLoading,
                    onPressed: () => getIt<AuthCubit>().signInWithGoogle(),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
