import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:material_ui/material_ui.dart';

class PreferencesService {
  const new(this._repository);

  final PreferencesRepository? _repository;

  ThemeMode getThemeMode() {
    return _repository?.readThemeMode() ?? .system;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _repository?.writeThemeMode(mode);
  }

  ThemeMode resolveToggledThemeMode({required Brightness currentBrightness}) {
    return currentBrightness == .dark ? .light : .dark;
  }

  Locale? getLocale() {
    return _repository?.readLocale();
  }

  Future<void> setLocale(Locale? locale) async {
    await _repository?.writeLocale(locale);
  }

  Locale resolveToggledLocale({required Locale currentLocale}) {
    final isIndonesian = currentLocale.languageCode == 'id';
    return isIndonesian ? const Locale('en') : const Locale('id');
  }

  bool getAutoSyncOverVpn() {
    return _repository?.readAutoSyncOverVpn() ?? false;
  }

  Future<void> setAutoSyncOverVpn({required bool enabled}) async {
    await _repository?.writeAutoSyncOverVpn(enabled: enabled);
  }
}
