import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/server_config.dart';

void main() {
  group('ServerConfig.isValid', () {
    test('returns true for valid host, port, and token', () {
      const config = ServerConfig(
        host: '192.168.1.100',
        port: 8080,
        token: 'secret-token',
      );

      expect(config.isValid, isTrue);
    });

    test('returns false when host is empty or whitespace', () {
      const emptyHost = ServerConfig(
        host: '',
        port: 8080,
        token: 'secret-token',
      );
      const blankHost = ServerConfig(
        host: '   ',
        port: 8080,
        token: 'secret-token',
      );

      expect(emptyHost.isValid, isFalse);
      expect(blankHost.isValid, isFalse);
    });

    test('returns false when port is out of valid range', () {
      const zeroPort = ServerConfig(
        host: '192.168.1.100',
        port: 0,
        token: 'secret-token',
      );
      const negativePort = ServerConfig(
        host: '192.168.1.100',
        port: -1,
        token: 'secret-token',
      );
      const highPort = ServerConfig(
        host: '192.168.1.100',
        port: 65536,
        token: 'secret-token',
      );

      expect(zeroPort.isValid, isFalse);
      expect(negativePort.isValid, isFalse);
      expect(highPort.isValid, isFalse);
    });

    test('returns false when token is empty or whitespace', () {
      const emptyToken = ServerConfig(
        host: '192.168.1.100',
        port: 8080,
        token: '',
      );
      const blankToken = ServerConfig(
        host: '192.168.1.100',
        port: 8080,
        token: '   ',
      );

      expect(emptyToken.isValid, isFalse);
      expect(blankToken.isValid, isFalse);
    });
  });
}
