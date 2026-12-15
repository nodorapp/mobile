import 'package:flutter/material.dart';

/// The one primary-action button widget every feature screen should reach
/// for (sign in, sign out, submit, confirm, ...) instead of a bare
/// [ElevatedButton] — so loading state looks and behaves the same
/// everywhere, and a future visual pass (Phase 8 polish) only has to
/// change it in one place.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  static const _spinner = SizedBox(
    width: 18,
    height: 18,
    child: CircularProgressIndicator(strokeWidth: 2),
  );

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;

    if (icon == null) {
      return ElevatedButton(
        onPressed: effectiveOnPressed,
        child: isLoading ? _spinner : Text(label),
      );
    }

    return ElevatedButton.icon(
      onPressed: effectiveOnPressed,
      icon: isLoading ? _spinner : Icon(icon),
      label: Text(label),
    );
  }
}
