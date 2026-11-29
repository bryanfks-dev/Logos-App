import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_settings_provider.freezed.dart';
part 'sync_settings_provider.g.dart';

@freezed
abstract class SyncSettingsState with _$SyncSettingsState {
  const factory({
    @Default(true) bool isSynced,
    @Default(false) bool isSyncing,
    @Default(false) bool autoSyncOverVpn,
    @Default(false) bool hasSyncedManually,
  }) = _SyncSettingsState;

  const new _();
}

@Riverpod(keepAlive: true)
class SyncSettingsController extends _$SyncSettingsController {
  var _hasPendingUpdate = false;

  @override
  SyncSettingsState build() {
    _hasPendingUpdate = false;
    unawaited(_hydrate());
    return const SyncSettingsState();
  }

  set autoSyncOverVpn(bool enabled) {
    _hasPendingUpdate = true;
    state = state.copyWith(autoSyncOverVpn: enabled);
    unawaited(_persistAutoSyncOverVpn(enabled: enabled));
  }

  bool get autoSyncOverVpn => state.autoSyncOverVpn;

  void syncNow() {
    if (state.isSyncing) {
      return;
    }

    state = state.copyWith(
      isSynced: true,
      isSyncing: false,
      hasSyncedManually: true,
    );
  }

  Future<void> _hydrate() async {
    final service = await ref.read(preferencesServiceProvider.future);
    if (!ref.mounted || _hasPendingUpdate) {
      return;
    }

    state = state.copyWith(autoSyncOverVpn: service.getAutoSyncOverVpn());
  }

  Future<void> _persistAutoSyncOverVpn({required bool enabled}) async {
    final service = await ref.read(preferencesServiceProvider.future);
    await service.setAutoSyncOverVpn(enabled: enabled);
  }
}
