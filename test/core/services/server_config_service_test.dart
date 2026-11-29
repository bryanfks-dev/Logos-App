import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/core/services/server_config_service.dart';
import 'package:logos/infrastructures/storage/server_config_repository.dart';

void main() {
  group('ServerConfigService', () {
    test('returns null when repository is null', () async {
      const service = ServerConfigService(null);

      expect(await service.getConfig(), isNull);
      await service.saveConfig(
        const ServerConfig(host: '192.168.1.1', port: 8080, token: 'token'),
      );
    });

    test('delegates getConfig and saveConfig to repository', () async {
      FlutterSecureStorage.setMockInitialValues({});
      const repository = ServerConfigRepository(FlutterSecureStorage());
      const service = ServerConfigService(repository);
      const config = ServerConfig(
        host: '192.168.1.100',
        port: 8080,
        token: 'secret-token',
      );

      await service.saveConfig(config);
      expect(await service.getConfig(), config);

      await service.saveConfig(null);
      expect(await service.getConfig(), isNull);
    });

    test('buildConfig trims host and token', () {
      const service = ServerConfigService(null);

      final config = service.buildConfig(
        host: '  192.168.1.100  ',
        port: 8080,
        token: '  secret-token  ',
      );

      expect(config.host, '192.168.1.100');
      expect(config.port, 8080);
      expect(config.token, 'secret-token');
    });
  });
}
