import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/presentation/providers/locale_provider.dart';

void main() {
  group('LocaleController', () {
    test('defaults to null (system locale)', () {
      final container = ProviderContainer.test();

      expect(container.read(localeControllerProvider), isNull);
    });

    test('locale setter updates the active locale', () {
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

    test('toggle switches between en and id based on currentLocale', () {
      final container = ProviderContainer.test();
      final notifier = container.read(localeControllerProvider.notifier)
        ..toggle(currentLocale: const Locale('en'));
      expect(container.read(localeControllerProvider), const Locale('id'));

      notifier.toggle(currentLocale: const Locale('id'));
      expect(container.read(localeControllerProvider), const Locale('en'));
    });
  });
}
