import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/infrastructures/storage/server_config_repository.dart';
import 'package:logos/presentation/providers/server_config_provider.dart';
import 'package:logos/presentation/providers/storage_provider.dart';

void main() {
  group('ServerConfigController', () {
    test('defaults to null when no config is stored', () {
      FlutterSecureStorage.setMockInitialValues({});
      final container = ProviderContainer.test();

      expect(container.read(serverConfigControllerProvider), isNull);
    });

    test('hydrates from FlutterSecureStorage on initialization', () async {
      const initial = ServerConfig(
        host: '10.0.0.2',
        port: 8443,
        token: 'token-123',
      );
      FlutterSecureStorage.setMockInitialValues({
        kServerConfigStorageKey: jsonEncode(initial.toJson()),
      });
      final container = ProviderContainer.test()
        ..read(serverConfigControllerProvider);
      await Future<void>.delayed(Duration.zero);

      expect(container.read(serverConfigControllerProvider), initial);
    });

    test('update and config setter persist to FlutterSecureStorage', () async {
      FlutterSecureStorage.setMockInitialValues({});
      final container = ProviderContainer.test();

      container
          .read(serverConfigControllerProvider.notifier)
          .update(host: '192.168.1.50', port: 8080, token: 'my-token');
      await Future<void>.delayed(Duration.zero);

      const expected = ServerConfig(
        host: '192.168.1.50',
        port: 8080,
        token: 'my-token',
      );
      expect(container.read(serverConfigControllerProvider), expected);
      expect(
        await container.read(serverConfigRepositoryProvider).read(),
        expected,
      );

      container.read(serverConfigControllerProvider.notifier).config = null;
      await Future<void>.delayed(Duration.zero);

      expect(container.read(serverConfigControllerProvider), isNull);
      expect(
        await container.read(serverConfigRepositoryProvider).read(),
        isNull,
      );
    });
  });
}
