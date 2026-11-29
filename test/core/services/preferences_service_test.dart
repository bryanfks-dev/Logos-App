import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/services/preferences_service.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('PreferencesService', () {
    test('returns defaults when repository is null', () async {
      const service = PreferencesService(null);

      expect(service.getThemeMode(), ThemeMode.system);
      expect(service.getLocale(), isNull);
      expect(service.getAutoSyncOverVpn(), isFalse);

      await service.setThemeMode(.dark);
      await service.setLocale(const Locale('id'));
      await service.setAutoSyncOverVpn(enabled: true);
    });

    test('delegates reads and writes to PreferencesRepository', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final repository = PreferencesRepository(prefs);
      final service = PreferencesService(repository);

      await service.setThemeMode(.dark);
      await service.setLocale(const Locale('id'));
      await service.setAutoSyncOverVpn(enabled: true);

      expect(service.getThemeMode(), ThemeMode.dark);
      expect(service.getLocale(), const Locale('id'));
      expect(service.getAutoSyncOverVpn(), isTrue);
    });

    test('resolves toggled theme mode and locale', () {
      const service = PreferencesService(null);

      expect(
        service.resolveToggledThemeMode(currentBrightness: .light),
        ThemeMode.dark,
      );
      expect(
        service.resolveToggledThemeMode(currentBrightness: .dark),
        ThemeMode.light,
      );
      expect(
        service.resolveToggledLocale(currentLocale: const Locale('en')),
        const Locale('id'),
      );
      expect(
        service.resolveToggledLocale(currentLocale: const Locale('id')),
        const Locale('en'),
      );
    });
  });
}
