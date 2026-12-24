import 'package:shared_preferences/shared_preferences.dart';

/// Единственное место, где приложение обращается к SharedPreferences.
class PreferencesService {
  PreferencesService(this._prefs);

  static Future<PreferencesService> create() async =>
      PreferencesService(await SharedPreferences.getInstance());

  final SharedPreferences _prefs;

  String? get locale => _prefs.getString('locale');
  Future<void> setLocale(String value) => _prefs.setString('locale', value);

  String? get theme => _prefs.getString('theme');
  Future<void> setTheme(String value) => _prefs.setString('theme', value);

  bool get onboardingDone => _prefs.getBool('onboardingDone') ?? false;
  Future<void> setOnboardingDone() => _prefs.setBool('onboardingDone', true);

  String? get city => _prefs.getString('city');
  Future<void> setCity(String value) => _prefs.setString('city', value);

  String? get filter => _prefs.getString('filter');
  Future<void> setFilter(String? value) => value == null
      ? _prefs.remove('filter')
      : _prefs.setString('filter', value);
}
