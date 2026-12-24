import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/city.dart';
import '../models/eco_action.dart';
import '../services/preferences_service.dart';

class SettingsState {
  const SettingsState({
    required this.locale,
    required this.themeMode,
    required this.onboardingDone,
    required this.city,
    required this.filter,
  });

  /// Восстановление всех настроек при запуске.
  factory SettingsState.restore(PreferencesService prefs) {
    final filter = prefs.filter;
    return SettingsState(
      locale: Locale(prefs.locale ?? 'ru'),
      themeMode: ThemeMode.values.firstWhere(
        (mode) => mode.name == prefs.theme,
        orElse: () => ThemeMode.system,
      ),
      onboardingDone: prefs.onboardingDone,
      city: City.fromName(prefs.city),
      filter: filter == null ? null : EcoCategory.fromName(filter),
    );
  }

  final Locale locale;
  final ThemeMode themeMode;
  final bool onboardingDone;
  final City city;

  /// Категория в списке действий, null значит «все».
  final EcoCategory? filter;
}

/// После каждого изменения состояние заново читается из SharedPreferences,
/// так что экран всегда показывает то, что действительно сохранено.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefs) : super(SettingsState.restore(_prefs));

  final PreferencesService _prefs;

  Future<void> setLocale(String code) => _apply(_prefs.setLocale(code));

  Future<void> setTheme(ThemeMode mode) => _apply(_prefs.setTheme(mode.name));

  Future<void> finishOnboarding() => _apply(_prefs.setOnboardingDone());

  Future<void> setCity(City city) => _apply(_prefs.setCity(city.name));

  Future<void> setFilter(EcoCategory? category) =>
      _apply(_prefs.setFilter(category?.name));

  Future<void> _apply(Future<void> write) async {
    await write;
    if (!isClosed) emit(SettingsState.restore(_prefs));
  }
}
