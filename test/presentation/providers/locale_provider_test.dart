import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:logos/presentation/providers/locale_provider.dart';
import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('LocaleController', () {
    test('defaults to null (system locale)', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();

      expect(container.read(localeControllerProvider), isNull);
    });

    test('locale setter updates the active locale', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();

      final notifier = container.read(localeControllerProvider.notifier)
        ..locale = const Locale('id');
      expect(notifier.locale, const Locale('id'));
      expect(container.read(localeControllerProvider), const Locale('id'));

      notifier.locale = const Locale('en');
      expect(container.read(localeControllerProvider), const Locale('en'));

      notifier.locale = null;
      expect(container.read(localeControllerProvider), isNull);
    });

    test('toggle switches between en and id based on currentLocale', () async {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();
      final notifier = container.read(localeControllerProvider.notifier);

      await notifier.toggle(currentLocale: const Locale('en'));
      expect(container.read(localeControllerProvider), const Locale('id'));

      await notifier.toggle(currentLocale: const Locale('id'));
      expect(container.read(localeControllerProvider), const Locale('en'));
    });

    test('hydrates from and persists to SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({kLocalePreferenceKey: 'id'});
      final container = ProviderContainer.test()
        ..read(localeControllerProvider);
      await container.read(preferencesServiceProvider.future);
      await Future<void>.delayed(Duration.zero);

      expect(container.read(localeControllerProvider), const Locale('id'));

      container.read(localeControllerProvider.notifier).locale = const Locale(
        'en',
      );
      await Future<void>.delayed(Duration.zero);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(kLocalePreferenceKey), 'en');

      container.read(localeControllerProvider.notifier).locale = null;
      await Future<void>.delayed(Duration.zero);

      expect(prefs.getString(kLocalePreferenceKey), isNull);
    });
  });
}
