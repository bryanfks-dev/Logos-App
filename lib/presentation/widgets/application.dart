import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_i18n/flutter_i18n.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logos/core/constants/localization_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/providers/locale_provider.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/theme/theme.dart';
import 'package:material_ui/material_ui.dart';

class Application extends HookConsumerWidget {
  const new({super.key, this.home, this.themeMode, this.locale});

  final Widget? home;

  final ThemeMode? themeMode;

  final Locale? locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeThemeMode = themeMode ?? ref.watch(themeModeControllerProvider);
    final activeLocale = locale ?? ref.watch(localeControllerProvider);
    final flutterI18nDelegate = useMemoized(
      () => FlutterI18nDelegate(
        translationLoader: FileTranslationLoader(basePath: kI18nBasePath),
      ),
    );

    return MaterialApp(
      onGenerateTitle: (context) =>
          context.translate('app.title', fallback: 'Logos'),
      locale: activeLocale,
      localizationsDelegates: [
        flutterI18nDelegate,
        ...FLocalizations.localizationsDelegates,
      ],
      supportedLocales: kSupportedLocales,
      theme: lightTheme.toApproximateMaterialTheme(),
      darkTheme: darkTheme.toApproximateMaterialTheme(),
      themeMode: activeThemeMode,
      builder: (context, child) {
        if (child == null) {
          return const SizedBox.shrink();
        }

        final themeData = Theme.brightnessOf(context) == .light
            ? lightTheme
            : darkTheme;

        return FTheme(
          data: themeData,
          child: FToaster(child: FTooltipGroup(child: child)),
        );
      },
      home: home ?? const NotesLibraryScreen(),
    );
  }
}
