import 'package:flutter/widgets.dart';
import 'package:flutter_i18n/flutter_i18n.dart';

extension LocalizationBuildContextExtension on BuildContext {
  String translate(
    String key, {
    String? fallback,
    Map<String, String>? params,
  }) {
    final instance = Localizations.of<FlutterI18n>(this, FlutterI18n);
    if (instance == null) {
      return fallback ?? key;
    }

    return FlutterI18n.translate(this, key, translationParams: params);
  }

  String plural(String key, int value) {
    final instance = Localizations.of<FlutterI18n>(this, FlutterI18n);
    if (instance == null) {
      return '$value';
    }

    return FlutterI18n.plural(this, key, value);
  }
}
