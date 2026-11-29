import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logos/core/models/server_config.dart';

const String kServerConfigStorageKey = 'server.config';

class ServerConfigRepository {
  const new(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  Future<ServerConfig?> read() async {
    try {
      final raw = await _secureStorage.read(key: kServerConfigStorageKey);
      if (raw == null || raw.isEmpty) {
        return null;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }

      if (decoded['host'] is! String ||
          decoded['port'] is! int ||
          decoded['token'] is! String) {
        return null;
      }

      return ServerConfig.fromJson(decoded);
    } on MissingPluginException {
      return null;
    } on FormatException {
      return null;
    }
  }

  Future<void> write(ServerConfig? config) async {
    try {
      if (config == null) {
        await _secureStorage.delete(key: kServerConfigStorageKey);
        return;
      }

      await _secureStorage.write(
        key: kServerConfigStorageKey,
        value: jsonEncode(config.toJson()),
      );
    } on MissingPluginException {
      return;
    }
  }
}
