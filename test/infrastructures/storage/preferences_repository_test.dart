import 'package:flutter_test/flutter_test.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('PreferencesRepository', () {
    test('returns defaults when no values are stored', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      expect(repository.readThemeMode(), ThemeMode.system);
      expect(repository.readLocale(), isNull);
      expect(repository.readAutoSyncOverVpn(), isFalse);
    });

    test('persists and reads theme mode', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      await repository.writeThemeMode(.dark);
      expect(repository.readThemeMode(), ThemeMode.dark);

      await repository.writeThemeMode(.light);
      expect(repository.readThemeMode(), ThemeMode.light);

      await repository.writeThemeMode(.system);
      expect(repository.readThemeMode(), ThemeMode.system);
    });

    test('falls back to system theme mode for invalid stored values', () async {
      SharedPreferences.setMockInitialValues({
        kThemeModePreferenceKey: 'invalid-mode',
      });
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      expect(repository.readThemeMode(), ThemeMode.system);
    });

    test('persists, reads, and clears supported locales', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      await repository.writeLocale(const Locale('id'));
      expect(repository.readLocale(), const Locale('id'));

      await repository.writeLocale(const Locale('en'));
      expect(repository.readLocale(), const Locale('en'));

      await repository.writeLocale(null);
      expect(repository.readLocale(), isNull);
    });

    test('returns null for unsupported or empty stored locales', () async {
      SharedPreferences.setMockInitialValues({kLocalePreferenceKey: 'fr'});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      expect(repository.readLocale(), isNull);

      await prefs.setString(kLocalePreferenceKey, '');
      expect(repository.readLocale(), isNull);
    });

    test('persists and reads autoSyncOverVpn', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);

      await repository.writeAutoSyncOverVpn(enabled: true);
      expect(repository.readAutoSyncOverVpn(), isTrue);

      await repository.writeAutoSyncOverVpn(enabled: false);
      expect(repository.readAutoSyncOverVpn(), isFalse);
    });
  });
}
