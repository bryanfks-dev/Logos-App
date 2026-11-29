import 'dart:async';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logos/presentation/providers/storage_provider.dart';

final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  var _hasPendingUpdate = false;

  @override
  Locale? build() {
    _hasPendingUpdate = false;
    unawaited(_hydrate());
    return null;
  }

  Locale? get locale => state;

  set locale(Locale? nextLocale) {
    _hasPendingUpdate = true;
    state = nextLocale;
    unawaited(_persist(nextLocale));
  }

  Future<void> toggle({required Locale currentLocale}) async {
    final service = await ref.read(preferencesServiceProvider.future);
    locale = service.resolveToggledLocale(currentLocale: currentLocale);
  }

  Future<void> _hydrate() async {
    final service = await ref.read(preferencesServiceProvider.future);
    if (!ref.mounted || _hasPendingUpdate) {
      return;
    }

    state = service.getLocale();
  }

  Future<void> _persist(Locale? nextLocale) async {
    final service = await ref.read(preferencesServiceProvider.future);
    await service.setLocale(nextLocale);
  }
}
