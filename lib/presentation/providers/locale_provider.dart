import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  Locale? get locale => state;

  set locale(Locale? nextLocale) {
    state = nextLocale;
  }

  void toggle({required Locale currentLocale}) {
    final isIndonesian = currentLocale.languageCode == 'id';
    state = isIndonesian ? const Locale('en') : const Locale('id');
  }
}
