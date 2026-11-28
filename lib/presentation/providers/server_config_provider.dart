import 'package:logos/core/models/server_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'server_config_provider.g.dart';

@Riverpod(keepAlive: true)
class ServerConfigController extends _$ServerConfigController {
  @override
  ServerConfig? build() => null;

  ServerConfig? get config => state;

  set config(ServerConfig? next) => state = next;

  void update({
    required String host,
    required int port,
    required String token,
  }) {
    state = ServerConfig(host: host, port: port, token: token);
  }
}
