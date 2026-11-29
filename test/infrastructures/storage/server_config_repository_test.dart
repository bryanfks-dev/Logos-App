import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/infrastructures/storage/server_config_repository.dart';

void main() {
  group('ServerConfigRepository', () {
    test('returns null when no config is stored', () async {
      FlutterSecureStorage.setMockInitialValues({});
      const repository = ServerConfigRepository(FlutterSecureStorage());

      expect(await repository.read(), isNull);
    });

    test('persists, reads, and deletes server config', () async {
      FlutterSecureStorage.setMockInitialValues({});
      const repository = ServerConfigRepository(FlutterSecureStorage());
      const config = ServerConfig(
        host: '192.168.1.100',
        port: 8080,
        token: 'secret-token',
      );

      await repository.write(config);
      expect(await repository.read(), config);

      await repository.write(null);
      expect(await repository.read(), isNull);
    });

    test('returns null when stored JSON is malformed or invalid', () async {
      FlutterSecureStorage.setMockInitialValues({
        kServerConfigStorageKey: 'not-valid-json',
      });
      const repository = ServerConfigRepository(FlutterSecureStorage());

      expect(await repository.read(), isNull);

      FlutterSecureStorage.setMockInitialValues({
        kServerConfigStorageKey: jsonEncode(['unexpected-list']),
      });
      expect(await repository.read(), isNull);
    });
  });
}
