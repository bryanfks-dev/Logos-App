// lib/presentation/models/server_config.dart
// Data class representing server configuration.
// No comments per user rule; descriptive naming is sufficient.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_config.freezed.dart';
part 'server_config.g.dart';

@freezed
abstract class ServerConfig with _$ServerConfig {
  const factory({
    required String host,
    required int port,
    required String token,
  }) = _ServerConfig;

  factory fromJson(Map<String, dynamic> json) => _$ServerConfigFromJson(json);
}
