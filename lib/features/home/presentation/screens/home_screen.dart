import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Placeholder post-login landing screen. Business features land here one
/// by one from Fase 5 of the bootstrap plan (organizations, projects,
/// observations, ...) — this just proves the auth flow actually works.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nodorap')),
      body: Center(
        child: BlocBuilder<AuthCubit, AuthState>(
          bloc: getIt<AuthCubit>(),
          builder: (context, state) {
            final isLoggingOut = state is AuthLoading;
            final signedInEmail = state.whenOrNull(
              success: (user) => user.email,
            );

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  signedInEmail == null
                      ? 'Signed in'
                      : 'Signed in as $signedInEmail',
                  style: context.titleMedium,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: isLoggingOut
                      ? null
                      : () => getIt<AuthCubit>().logout(),
                  child: isLoggingOut
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Sign out'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
