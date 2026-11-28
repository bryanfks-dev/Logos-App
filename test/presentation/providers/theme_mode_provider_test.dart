import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ThemeModeController', () {
    test('defaults to ThemeMode.system', () {
      final container = ProviderContainer.test();

      expect(container.read(themeModeControllerProvider), ThemeMode.system);
    });

    test('themeMode setter updates the active theme mode', () {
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

    test('toggle switches between light and dark based on brightness', () {
      final container = ProviderContainer.test();
      final notifier = container.read(themeModeControllerProvider.notifier)
        ..toggle(currentBrightness: .light);
      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      notifier.toggle(currentBrightness: .dark);
      expect(container.read(themeModeControllerProvider), ThemeMode.light);
    });
  });
}
