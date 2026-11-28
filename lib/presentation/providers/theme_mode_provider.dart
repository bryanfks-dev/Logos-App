import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() => .system;

  ThemeMode get themeMode => state;

  set themeMode(ThemeMode mode) {
    state = mode;
  }

  void toggle({required Brightness currentBrightness}) {
    state = currentBrightness == .dark ? .light : .dark;
  }
}
