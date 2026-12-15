import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores non-sensitive user preferences.
/// Sensitive data (tokens, credentials) lives in [SecureStorageService].
@lazySingleton
class PreferencesService {
  const PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  // ---------------------------------------------------------------------------
  // Example preference — add project-specific keys here.
  // ---------------------------------------------------------------------------

  bool get onboardingCompleted =>
      _prefs.getBool('onboarding_completed') ?? false;

  set onboardingCompleted(bool value) =>
      _prefs.setBool('onboarding_completed', value);

  // ---------------------------------------------------------------------------
  // "Last active project" — deliberately local-only, never synced to the
  // backend or through the offline sync protocol (ADR-0037): a project
  // switch happens far more often than an organization switch, often
  // while offline, so this is purely a per-device landing convenience.
  // ---------------------------------------------------------------------------

  String? get lastActiveProjectId => _prefs.getString('last_active_project_id');

  set lastActiveProjectId(String? value) {
    if (value == null) {
      _prefs.remove('last_active_project_id');
    } else {
      _prefs.setString('last_active_project_id', value);
    }
  }

  // ---------------------------------------------------------------------------
  // Sync cursor (Fase 4) — the highest `sync_seq` `SyncEngine` has pulled.
  // Per-user bookkeeping, not one of ADR-0031's synced aggregates; reset
  // on sign-out so the next signed-in user on this device pulls from 0.
  // ---------------------------------------------------------------------------

  int get lastSyncCursor => _prefs.getInt('last_sync_cursor') ?? 0;

  set lastSyncCursor(int value) => _prefs.setInt('last_sync_cursor', value);

  // ---------------------------------------------------------------------------
  // Theme mode (Fase 8 polish) — survives sign-out/clear deliberately
  // (not reset in [clear]): it's a device display preference, not
  // per-user account state.
  // ---------------------------------------------------------------------------

  ThemeMode get themeMode {
    return switch (_prefs.getString('theme_mode')) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  set themeMode(ThemeMode value) => _prefs.setString('theme_mode', value.name);

  Future<void> clear() => _prefs.clear();
}
