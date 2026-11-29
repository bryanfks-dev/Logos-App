import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('SyncSettingsController', () {
    test('defaults to synced, not syncing, and autoSyncOverVpn disabled', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();
      final state = container.read(syncSettingsControllerProvider);

      expect(state.isSynced, isTrue);
      expect(state.isSyncing, isFalse);
      expect(state.autoSyncOverVpn, isFalse);
      expect(state.hasSyncedManually, isFalse);
    });

    test('autoSyncOverVpn setter updates preference state', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();
      final notifier = container.read(syncSettingsControllerProvider.notifier)
        ..autoSyncOverVpn = true;

      expect(notifier.autoSyncOverVpn, isTrue);
      expect(
        container.read(syncSettingsControllerProvider).autoSyncOverVpn,
        isTrue,
      );
    });

    test('syncNow marks state as synced and manually synced', () {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer.test();
      container.read(syncSettingsControllerProvider.notifier).syncNow();

      final state = container.read(syncSettingsControllerProvider);
      expect(state.isSynced, isTrue);
      expect(state.isSyncing, isFalse);
      expect(state.hasSyncedManually, isTrue);
    });

    test(
      'hydrates autoSyncOverVpn from and persists to SharedPreferences',
      () async {
        SharedPreferences.setMockInitialValues({
          kAutoSyncOverVpnPreferenceKey: true,
        });
        final container = ProviderContainer.test()
          ..read(syncSettingsControllerProvider);
        await container.read(preferencesServiceProvider.future);
        await Future<void>.delayed(Duration.zero);

        expect(
          container.read(syncSettingsControllerProvider).autoSyncOverVpn,
          isTrue,
        );

        container
                .read(syncSettingsControllerProvider.notifier)
                .autoSyncOverVpn =
            false;
        await Future<void>.delayed(Duration.zero);

        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool(kAutoSyncOverVpnPreferenceKey), isFalse);
      },
    );
  });
}
