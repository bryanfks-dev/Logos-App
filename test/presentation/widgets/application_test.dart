import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/providers/locale_provider.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:logos/presentation/theme/theme.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Application', () {
    testWidgets('renders Forui shell and theme wrappers in light mode', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      expect(find.byType(FTheme), findsOneWidget);
      expect(find.byType(FToaster), findsOneWidget);
      expect(find.byType(FTooltipGroup), findsOneWidget);
      expect(find.byType(FScaffold), findsOneWidget);

      final themeWidget = tester.widget<FTheme>(find.byType(FTheme));
      expect(themeWidget.data.colors.brightness, lightTheme.colors.brightness);
      expect(themeWidget.data.colors.primary, lightTheme.colors.primary);
    });

    testWidgets('uses darkTheme when platform brightness is dark', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      final themeWidget = tester.widget<FTheme>(find.byType(FTheme));
      expect(themeWidget.data.colors.brightness, darkTheme.colors.brightness);
      expect(themeWidget.data.colors.primary, darkTheme.colors.primary);
    });

    testWidgets('uses explicit dark themeMode even when platform is light', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(
        const ProviderScope(child: Application(themeMode: ThemeMode.dark)),
      );
      await tester.pumpAndSettle();

      final themeWidget = tester.widget<FTheme>(find.byType(FTheme));
      expect(themeWidget.data.colors.brightness, darkTheme.colors.brightness);
      expect(themeWidget.data.colors.primary, darkTheme.colors.primary);
    });

    testWidgets('uses explicit light themeMode even when platform is dark', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(
        const ProviderScope(child: Application(themeMode: ThemeMode.light)),
      );
      await tester.pumpAndSettle();

      final themeWidget = tester.widget<FTheme>(find.byType(FTheme));
      expect(themeWidget.data.colors.brightness, lightTheme.colors.brightness);
      expect(themeWidget.data.colors.primary, lightTheme.colors.primary);
    });

    testWidgets('reacts to themeModeControllerProvider updates', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      final container = ProviderContainer.test();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const Application(),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        tester.widget<FTheme>(find.byType(FTheme)).data.colors.brightness,
        Brightness.light,
      );

      container.read(themeModeControllerProvider.notifier).themeMode = .dark;
      await tester.pumpAndSettle();

      expect(
        tester.widget<FTheme>(find.byType(FTheme)).data.colors.brightness,
        Brightness.dark,
      );
    });

    testWidgets(
      'reacts to localeControllerProvider updates between en and id',
      (tester) async {
        final container = ProviderContainer.test();
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const Application(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Your Notes'), findsOneWidget);
        expect(find.text('New Note'), findsOneWidget);

        container.read(localeControllerProvider.notifier).locale = const Locale(
          'id',
        );
        await tester.pumpAndSettle();

        expect(find.text('Catatan Anda'), findsOneWidget);
        expect(find.text('Catatan Baru'), findsOneWidget);

        container.read(localeControllerProvider.notifier).locale = const Locale(
          'en',
        );
        await tester.pumpAndSettle();

        expect(find.text('Your Notes'), findsOneWidget);
        expect(find.text('New Note'), findsOneWidget);
      },
    );

    testWidgets('renders custom home widget when provided', (tester) async {
      const customKey = Key('custom-home');

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(
            home: FScaffold(child: SizedBox(key: customKey)),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(customKey), findsOneWidget);
    });
  });
}
