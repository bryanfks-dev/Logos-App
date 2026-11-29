import 'dart:async';

import 'package:logos/core/models/server_config.dart';
import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'server_config_provider.g.dart';

@Riverpod(keepAlive: true)
class ServerConfigController extends _$ServerConfigController {
  var _hasPendingUpdate = false;

  @override
  ServerConfig? build() {
    _hasPendingUpdate = false;
    unawaited(_hydrate());
    return null;
  }

  ServerConfig? get config => state;

  set config(ServerConfig? next) {
    _hasPendingUpdate = true;
    state = next;
    unawaited(ref.read(serverConfigServiceProvider).saveConfig(next));
  }

  void update({
    required String host,
    required int port,
    required String token,
  }) {
    config = ref
        .read(serverConfigServiceProvider)
        .buildConfig(host: host, port: port, token: token);
  }

  Future<void> _hydrate() async {
    final loaded = await ref.read(serverConfigServiceProvider).getConfig();
    if (!ref.mounted || _hasPendingUpdate) {
      return;
    }

    state = loaded;
  }
}
