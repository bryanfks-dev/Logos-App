// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServerConfigController)
final serverConfigControllerProvider = ServerConfigControllerProvider._();

final class ServerConfigControllerProvider
    extends $NotifierProvider<ServerConfigController, ServerConfig?> {
  ServerConfigControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverConfigControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverConfigControllerHash();

  @$internal
  @override
  ServerConfigController create() => ServerConfigController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerConfig? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerConfig?>(value),
    );
  }
}

String _$serverConfigControllerHash() =>
    r'6c1893455532741c6862f09168bdb8310c2c552d';

abstract class _$ServerConfigController extends $Notifier<ServerConfig?> {
  ServerConfig? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ServerConfig?, ServerConfig?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServerConfig?, ServerConfig?>,
              ServerConfig?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
