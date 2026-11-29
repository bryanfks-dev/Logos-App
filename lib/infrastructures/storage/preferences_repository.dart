import 'package:logos/core/constants/localization_defaults.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kThemeModePreferenceKey = 'preferences.theme_mode';
const String kLocalePreferenceKey = 'preferences.locale';
const String kAutoSyncOverVpnPreferenceKey = 'preferences.auto_sync_over_vpn';

class PreferencesRepository {
  const new(this._preferences);

  final SharedPreferences _preferences;

  ThemeMode readThemeMode() {
    final stored = _preferences.getString(kThemeModePreferenceKey);
    return switch (stored) {
      'light' => .light,
      'dark' => .dark,
      _ => .system,
    };
  }

  Future<void> writeThemeMode(ThemeMode mode) {
    return _preferences.setString(kThemeModePreferenceKey, mode.name);
  }

  Locale? readLocale() {
    final stored = _preferences.getString(kLocalePreferenceKey);
    if (stored == null || stored.isEmpty) {
      return null;
    }

    final isSupported = kSupportedLocales.any(
      (locale) => locale.languageCode == stored,
    );
    if (!isSupported) {
      return null;
    }

    return Locale(stored);
  }

  Future<void> writeLocale(Locale? locale) {
    if (locale == null) {
      return _preferences.remove(kLocalePreferenceKey);
    }

    return _preferences.setString(kLocalePreferenceKey, locale.languageCode);
  }

  bool readAutoSyncOverVpn() {
    return _preferences.getBool(kAutoSyncOverVpnPreferenceKey) ?? false;
  }

  Future<void> writeAutoSyncOverVpn({required bool enabled}) {
    return _preferences.setBool(kAutoSyncOverVpnPreferenceKey, enabled);
  }
}
