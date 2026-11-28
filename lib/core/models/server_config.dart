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

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$ServerConfigFromJson(json);

  bool get isValid =>
      host.trim().isNotEmpty &&
      port > 0 &&
      port <= 65535 &&
      token.trim().isNotEmpty;
}
