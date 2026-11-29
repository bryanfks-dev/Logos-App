import 'package:logos/core/models/server_config.dart';
import 'package:logos/infrastructures/storage/server_config_repository.dart';

class ServerConfigService {
  const new(this._repository);

  final ServerConfigRepository? _repository;

  Future<ServerConfig?> getConfig() async {
    return await _repository?.read();
  }

  Future<void> saveConfig(ServerConfig? config) async {
    await _repository?.write(config);
  }

  ServerConfig buildConfig({
    required String host,
    required int port,
    required String token,
  }) {
    return ServerConfig(host: host.trim(), port: port, token: token.trim());
  }
}
