import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/screens/splash/screen.dart';
import 'package:logos/presentation/theme/theme.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SplashScreen', () {
    testWidgets('renders minimalist lowercase wordmark without Noto Sans', (
      tester,
    ) async {
      var completed = false;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: SplashScreen(
              duration: const Duration(milliseconds: 200),
              onCompleted: () {
                completed = true;
              },
            ),
          ),
        ),
      );
      await tester.pump();

      final wordmarkFinder = find.text('logos');
      expect(wordmarkFinder, findsOneWidget);
      expect(find.byIcon(FLucideIcons.bookOpen), findsNothing);
      expect(find.byType(FCircularProgress), findsNothing);
      expect(completed, isFalse);

      final wordmark = tester.widget<Text>(wordmarkFinder);
      expect(wordmark.style?.fontFamily, kBrandFontFamily);
      expect(wordmark.style?.fontFamily, isNot('Noto Sans'));
      expect(wordmark.style?.color, lightColors.primaryForeground);

      final scaffold = tester.widget<FScaffold>(find.byType(FScaffold));
      expect(scaffold.scaffoldStyle, isNotNull);

      await tester.pump(const Duration(milliseconds: 250));
      expect(completed, isTrue);
    });

    testWidgets('navigates to NotesLibraryScreen when duration completes', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: Application(
            home: SplashScreen(duration: Duration(milliseconds: 200)),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(NotesLibraryScreen), findsNothing);

      await tester.pumpAndSettle();

      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(NotesLibraryScreen), findsOneWidget);
    });

    testWidgets('applies dark theme colors when themeMode is dark', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            themeMode: .dark,
            home: SplashScreen(
              duration: const Duration(milliseconds: 200),
              onCompleted: () {},
            ),
          ),
        ),
      );
      await tester.pump();

      final themeWidget = tester.widget<FTheme>(find.byType(FTheme));
      expect(themeWidget.data.colors.brightness, Brightness.dark);
      expect(find.byType(SplashScreen), findsOneWidget);

      final wordmark = tester.widget<Text>(find.text('logos'));
      expect(wordmark.style?.color, darkColors.primaryForeground);

      await tester.pump(const Duration(milliseconds: 250));
    });
  });
}
