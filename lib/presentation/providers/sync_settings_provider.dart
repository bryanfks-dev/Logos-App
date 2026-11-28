import 'package:freezed_annotation/freezed_annotation.dart';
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
  @override
  SyncSettingsState build() => const SyncSettingsState();

  set autoSyncOverVpn(bool enabled) {
    state = state.copyWith(autoSyncOverVpn: enabled);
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
}
