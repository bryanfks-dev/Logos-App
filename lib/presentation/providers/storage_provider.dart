import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logos/core/services/preferences_service.dart';
import 'package:logos/core/services/server_config_service.dart';
import 'package:logos/infrastructures/storage/preferences_repository.dart';
import 'package:logos/infrastructures/storage/server_config_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'storage_provider.g.dart';

@Riverpod(keepAlive: true)
Future<SharedPreferences?> sharedPreferences(Ref ref) async {
  try {
    return await SharedPreferences.getInstance();
  } on MissingPluginException {
    return null;
  }
}

@Riverpod(keepAlive: true)
Future<PreferencesRepository?> preferencesRepository(Ref ref) async {
  final preferences = await ref.watch(sharedPreferencesProvider.future);
  if (preferences == null) {
    return null;
  }

  return PreferencesRepository(preferences);
}

@Riverpod(keepAlive: true)
Future<PreferencesService> preferencesService(Ref ref) async {
  final repository = await ref.watch(preferencesRepositoryProvider.future);
  return PreferencesService(repository);
}

@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) {
  return const FlutterSecureStorage();
}

@Riverpod(keepAlive: true)
ServerConfigRepository serverConfigRepository(Ref ref) {
  return ServerConfigRepository(ref.watch(flutterSecureStorageProvider));
}

@Riverpod(keepAlive: true)
ServerConfigService serverConfigService(Ref ref) {
  return ServerConfigService(ref.watch(serverConfigRepositoryProvider));
}
