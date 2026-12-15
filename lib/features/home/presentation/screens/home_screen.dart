import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Placeholder post-login landing screen. Business features land here one
/// by one from Fase 5 of the bootstrap plan (observations, ...) — the
/// organizations switcher (AppBar) and projects (button below) are the
/// first two.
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
                const SizedBox(height: 24),
                BlocBuilder<ActiveOrgCubit, ActiveOrgState>(
                  bloc: getIt<ActiveOrgCubit>(),
                  builder: (context, activeOrgState) {
                    final organizationId = activeOrgState.whenOrNull(
                      loaded: (organizationId) => organizationId,
                    );
                    return Column(
                      children: [
                        OutlinedButton(
                          onPressed: organizationId == null
                              ? null
                              : () => context.push(
                                    AppRoutes.projects,
                                    extra: organizationId,
                                  ),
                          child: Text(context.l10n.projectsTitle),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: organizationId == null
                              ? null
                              : () => context.push(
                                    AppRoutes.tickets,
                                    extra: organizationId,
                                  ),
                          child: Text(context.l10n.ticketsTitle),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: organizationId == null
                              ? null
                              : () => context.push(
                                    AppRoutes.billing,
                                    extra: organizationId,
                                  ),
                          child: Text(context.l10n.billingTitle),
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
