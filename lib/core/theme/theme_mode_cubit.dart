import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/utils/services/preferences_service.dart';

/// The single source of truth for [MaterialApp.router]'s `themeMode`,
/// persisted via [PreferencesService] so a manual light/dark choice
/// survives app restarts — defaults to [ThemeMode.system] until the
/// user picks one explicitly.
@lazySingleton
class ThemeModeCubit extends Cubit<ThemeMode> {
  ThemeModeCubit(this._preferences) : super(_preferences.themeMode);

  final PreferencesService _preferences;

  void setThemeMode(ThemeMode mode) {
    _preferences.themeMode = mode;
    emit(mode);
  }
}
