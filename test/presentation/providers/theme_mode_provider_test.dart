import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ThemeModeController', () {
    test('defaults to ThemeMode.system', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();

      expect(container.read(themeModeControllerProvider), ThemeMode.system);
    });

    test('themeMode setter updates the active theme mode', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();

      final notifier = container.read(themeModeControllerProvider.notifier)
        ..themeMode = .dark;
      expect(notifier.themeMode, ThemeMode.dark);
      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      notifier.themeMode = .light;
      expect(container.read(themeModeControllerProvider), ThemeMode.light);

      notifier.themeMode = .system;
      expect(container.read(themeModeControllerProvider), ThemeMode.system);
    });

    test(
      'toggle switches between light and dark based on brightness',
      () async {
        SharedPreferences.setMockInitialValues({});
        final container = ProviderContainer.test();
        final notifier = container.read(themeModeControllerProvider.notifier);

        await notifier.toggle(currentBrightness: .light);
        expect(container.read(themeModeControllerProvider), ThemeMode.dark);

        await notifier.toggle(currentBrightness: .dark);
        expect(container.read(themeModeControllerProvider), ThemeMode.light);
      },
    );

    test('hydrates from and persists to SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({kThemeModePreferenceKey: 'dark'});
      final container = ProviderContainer.test()
        ..read(themeModeControllerProvider);
      await container.read(preferencesServiceProvider.future);
      await Future<void>.delayed(Duration.zero);

      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      container.read(themeModeControllerProvider.notifier).themeMode = .light;
      await Future<void>.delayed(Duration.zero);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(kThemeModePreferenceKey), 'light');
    });
  });
}
