import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Placeholder post-login landing screen. Business features land here one
/// by one from Fase 5 of the bootstrap plan (projects, observations, ...)
/// — the organizations switcher is the first one, reached from the AppBar.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nodorap'),
        actions: [
          IconButton(
            icon: const Icon(Icons.business),
            tooltip: context.l10n.organizationsTitle,
            onPressed: () => context.push(AppRoutes.organizations),
          ),
        ],
      ),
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
                      ? context.l10n.homeSignedIn
                      : context.l10n.homeSignedInAs(signedInEmail),
                  style: context.titleMedium,
                ),
                const SizedBox(height: 24),
                AppPrimaryButton(
                  label: context.l10n.homeSignOut,
                  isLoading: isLoggingOut,
                  onPressed: () => getIt<AuthCubit>().logout(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
