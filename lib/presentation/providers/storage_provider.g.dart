// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storage_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences?>,
          SharedPreferences?,
          FutureOr<SharedPreferences?>
        >
    with
        $FutureModifier<SharedPreferences?>,
        $FutureProvider<SharedPreferences?> {
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences?> create(Ref ref) {
    return sharedPreferences(ref);
  }
}

String _$sharedPreferencesHash() => r'3d95d653a0a7c68181be5c80dbc73c241ca9d8a0';

@ProviderFor(preferencesRepository)
final preferencesRepositoryProvider = PreferencesRepositoryProvider._();

final class PreferencesRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<PreferencesRepository?>,
          PreferencesRepository?,
          FutureOr<PreferencesRepository?>
        >
    with
        $FutureModifier<PreferencesRepository?>,
        $FutureProvider<PreferencesRepository?> {
  PreferencesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preferencesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preferencesRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<PreferencesRepository?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PreferencesRepository?> create(Ref ref) {
    return preferencesRepository(ref);
  }
}

String _$preferencesRepositoryHash() =>
    r'f9ddbbd2e5d2194ab38dc1bc961b5640bba42895';

@ProviderFor(preferencesService)
final preferencesServiceProvider = PreferencesServiceProvider._();

final class PreferencesServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<PreferencesService>,
          PreferencesService,
          FutureOr<PreferencesService>
        >
    with
        $FutureModifier<PreferencesService>,
        $FutureProvider<PreferencesService> {
  PreferencesServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preferencesServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preferencesServiceHash();

  @$internal
  @override
  $FutureProviderElement<PreferencesService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PreferencesService> create(Ref ref) {
    return preferencesService(ref);
  }
}

String _$preferencesServiceHash() =>
    r'a838da23d1d0a0fc9acf8347752d2fc2544ac3b5';

@ProviderFor(flutterSecureStorage)
final flutterSecureStorageProvider = FlutterSecureStorageProvider._();

final class FlutterSecureStorageProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorage,
          FlutterSecureStorage,
          FlutterSecureStorage
        >
    with $Provider<FlutterSecureStorage> {
  FlutterSecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flutterSecureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flutterSecureStorageHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorage create(Ref ref) {
    return flutterSecureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorage>(value),
    );
  }
}

String _$flutterSecureStorageHash() =>
    r'74fc6ea2bb3b1f668a5f3e4f549614146c526484';

@ProviderFor(serverConfigRepository)
final serverConfigRepositoryProvider = ServerConfigRepositoryProvider._();

final class ServerConfigRepositoryProvider
    extends
        $FunctionalProvider<
          ServerConfigRepository,
          ServerConfigRepository,
          ServerConfigRepository
        >
    with $Provider<ServerConfigRepository> {
  ServerConfigRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverConfigRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverConfigRepositoryHash();

  @$internal
  @override
  $ProviderElement<ServerConfigRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ServerConfigRepository create(Ref ref) {
    return serverConfigRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerConfigRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerConfigRepository>(value),
    );
  }
}

String _$serverConfigRepositoryHash() =>
    r'a35c497f544adf442829f2ac6cdb2d3ea9760f7e';

@ProviderFor(serverConfigService)
final serverConfigServiceProvider = ServerConfigServiceProvider._();

final class ServerConfigServiceProvider
    extends
        $FunctionalProvider<
          ServerConfigService,
          ServerConfigService,
          ServerConfigService
        >
    with $Provider<ServerConfigService> {
  ServerConfigServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverConfigServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverConfigServiceHash();

  @$internal
  @override
  $ProviderElement<ServerConfigService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ServerConfigService create(Ref ref) {
    return serverConfigService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerConfigService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerConfigService>(value),
    );
  }
}

String _$serverConfigServiceHash() =>
    r'00fc4bc885dd6a205c0f1775cbf1e1ade1d342b3';
