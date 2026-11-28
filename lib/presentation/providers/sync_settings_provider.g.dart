// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SyncSettingsController)
final syncSettingsControllerProvider = SyncSettingsControllerProvider._();

final class SyncSettingsControllerProvider
    extends $NotifierProvider<SyncSettingsController, SyncSettingsState> {
  SyncSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncSettingsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncSettingsControllerHash();

  @$internal
  @override
  SyncSettingsController create() => SyncSettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncSettingsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncSettingsState>(value),
    );
  }
}

String _$syncSettingsControllerHash() =>
    r'084c055df64ca79a5fa48aafb4d5eeb1c3490c6c';

abstract class _$SyncSettingsController extends $Notifier<SyncSettingsState> {
  SyncSettingsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SyncSettingsState, SyncSettingsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SyncSettingsState, SyncSettingsState>,
              SyncSettingsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
