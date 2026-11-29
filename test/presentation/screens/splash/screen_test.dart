import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/screens/splash/screen.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SplashScreen', () {
    testWidgets('renders branding, subtitle, and progress indicator', (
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

      expect(find.text('Logos'), findsOneWidget);
      expect(find.text('Sermon Notes & Scripture'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.bookOpen), findsOneWidget);
      expect(find.byType(FCircularProgress), findsOneWidget);
      expect(completed, isFalse);

      await tester.pump(const Duration(milliseconds: 250));
      expect(completed, isTrue);
    });

    testWidgets('renders Indonesian subtitle when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            locale: const Locale('id'),
            home: SplashScreen(
              duration: const Duration(milliseconds: 200),
              onCompleted: () {},
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      expect(find.text('Logos'), findsOneWidget);
      expect(find.text('Catatan Khotbah & Alkitab'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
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

      await tester.pump(const Duration(milliseconds: 250));
    });
  });
}
