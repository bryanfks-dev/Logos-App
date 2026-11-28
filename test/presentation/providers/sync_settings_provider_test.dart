import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';

void main() {
  group('SyncSettingsController', () {
    test('defaults to synced, not syncing, and autoSyncOverVpn disabled', () {
      final container = ProviderContainer.test();
      final state = container.read(syncSettingsControllerProvider);

      expect(state.isSynced, isTrue);
      expect(state.isSyncing, isFalse);
      expect(state.autoSyncOverVpn, isFalse);
      expect(state.hasSyncedManually, isFalse);
    });

    test('autoSyncOverVpn setter updates preference state', () {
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
      final container = ProviderContainer.test();
      container.read(syncSettingsControllerProvider.notifier).syncNow();

      final state = container.read(syncSettingsControllerProvider);
      expect(state.isSynced, isTrue);
      expect(state.isSyncing, isFalse);
      expect(state.hasSyncedManually, isTrue);
    });
  });
}
