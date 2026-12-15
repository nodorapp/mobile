import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/auth/auth.dart';
import 'package:nodorap/features/organizations/organizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Post-login landing screen — the pilot for the app's iOS-flavored
/// design system (Fase 8 polish): a grouped list of rows, each feature
/// one tap away, the way iOS's own Settings app groups its sections.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nodorap'),
        actions: [
          IconButton(
            icon: const Icon(Icons.business_rounded),
            tooltip: context.l10n.organizationsTitle,
            onPressed: () => context.push(AppRoutes.organizations),
          ),
        ],
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        bloc: getIt<AuthCubit>(),
        builder: (context, state) {
          final isLoggingOut = state is AuthLoading;
          final signedInEmail = state.whenOrNull(
            success: (user) => user.email,
          );

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              _GroupLabel(signedInEmail ?? context.l10n.homeSignedIn),
              AppGroupedCard(
                dividerIndent: 56,
                children: [
                  BlocBuilder<ActiveOrgCubit, ActiveOrgState>(
                    bloc: getIt<ActiveOrgCubit>(),
                    builder: (context, activeOrgState) {
                      final organizationId = activeOrgState.whenOrNull(
                        loaded: (organizationId) => organizationId,
                      );

                      return Column(
                        children: [
                          _HomeRow(
                            icon: Icons.folder_rounded,
                            iconColor: context.primaryColor,
                            label: context.l10n.projectsTitle,
                            onTap: organizationId == null
                                ? null
                                : () => context.push(
                                      AppRoutes.projects,
                                      extra: organizationId,
                                    ),
                          ),
                          _HomeRow(
                            icon: Icons.support_agent_rounded,
                            iconColor: context.successColor,
                            label: context.l10n.ticketsTitle,
                            onTap: organizationId == null
                                ? null
                                : () => context.push(
                                      AppRoutes.tickets,
                                      extra: organizationId,
                                    ),
                          ),
                          _HomeRow(
                            icon: Icons.credit_card_rounded,
                            iconColor: context.warningColor,
                            label: context.l10n.billingTitle,
                            onTap: organizationId == null
                                ? null
                                : () => context.push(
                                      AppRoutes.billing,
                                      extra: organizationId,
                                    ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _GroupLabel(context.l10n.homeAppearance),
              AppGroupedCard(
                dividerIndent: 56,
                children: [
                  BlocBuilder<ThemeModeCubit, ThemeMode>(
                    bloc: getIt<ThemeModeCubit>(),
                    builder: (context, themeMode) {
                      final isDark = themeMode == ThemeMode.dark ||
                          (themeMode == ThemeMode.system &&
                              MediaQuery.platformBrightnessOf(context) ==
                                  Brightness.dark);

                      return _HomeRow(
                        icon: Icons.dark_mode_rounded,
                        iconColor: context.primaryColor,
                        label: context.l10n.homeDarkMode,
                        forceEnabled: true,
                        trailing: Switch.adaptive(
                          value: isDark,
                          onChanged: (value) =>
                              getIt<ThemeModeCubit>().setThemeMode(
                            value ? ThemeMode.dark : ThemeMode.light,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AppGroupedCard(
                dividerIndent: 56,
                children: [
                  _HomeRow(
                    icon: Icons.logout_rounded,
                    iconColor: context.errorColor,
                    label: context.l10n.homeSignOut,
                    labelColor: context.errorColor,
                    trailing: isLoggingOut
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const SizedBox.shrink(),
                    onTap:
                        isLoggingOut ? null : () => getIt<AuthCubit>().logout(),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// A small, muted section label above an [AppGroupedCard] — sentence
/// case, not the all-caps "eyebrow" convention, so it reads as the
/// screen's own content rather than decorative chrome.
class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(text, style: context.labelMedium),
    );
  }
}

class _HomeRow extends StatelessWidget {
  const _HomeRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.onTap,
    this.forceEnabled = false,
    this.labelColor,
    this.trailing,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback? onTap;
  final bool forceEnabled;
  final Color? labelColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final disabled = !forceEnabled && onTap == null;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: disabled ? context.disabledFillColor : iconColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 18,
                color: disabled ? context.mutedTextColor : Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: context.bodyLarge.copyWith(
                  color: disabled
                      ? context.mutedTextColor
                      : (labelColor ?? context.onBackgroundColor),
                ),
              ),
            ),
            if (trailing != null)
              trailing!
            else if (!disabled)
              Icon(
                Icons.chevron_right_rounded,
                color: context.mutedTextColor,
              ),
          ],
        ),
      ),
    );
  }
}
