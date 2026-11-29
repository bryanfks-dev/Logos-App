import 'dart:async';

import 'package:logos/presentation/providers/storage_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  var _hasPendingUpdate = false;

  @override
  ThemeMode build() {
    _hasPendingUpdate = false;
    unawaited(_hydrate());
    return .system;
  }

  ThemeMode get themeMode => state;

  set themeMode(ThemeMode mode) {
    _hasPendingUpdate = true;
    state = mode;
    unawaited(_persist(mode));
  }

  Future<void> toggle({required Brightness currentBrightness}) async {
    final service = await ref.read(preferencesServiceProvider.future);
    themeMode = service.resolveToggledThemeMode(
      currentBrightness: currentBrightness,
    );
  }

  Future<void> _hydrate() async {
    final service = await ref.read(preferencesServiceProvider.future);
    if (!ref.mounted || _hasPendingUpdate) {
      return;
    }

    state = service.getThemeMode();
  }

  Future<void> _persist(ThemeMode mode) async {
    final service = await ref.read(preferencesServiceProvider.future);
    await service.setThemeMode(mode);
  }
}
