import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_group_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_new_note_button.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_note_card.dart';
import 'package:logos/presentation/widgets/application.dart';

Finder byTypeGroupHeader(String title) => find.descendant(
  of: find.byType(NotesLibraryGroupHeader),
  matching: find.text(title),
);

void main() {
  group('NotesLibraryScreen', () {
    testWidgets('renders header, search, tabs, sample notes, and action', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      expect(find.text('Logos'), findsOneWidget);
      expect(find.text('Synced'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.cloudCheck), findsOneWidget);
      expect(find.text('Search notes & scripture'), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Recent'), findsOneWidget);
      expect(find.text('By Series'), findsOneWidget);
      expect(find.text('By Year'), findsOneWidget);
      expect(find.text('Your Notes'), findsOneWidget);
      expect(find.text('24 notes'), findsOneWidget);

      expect(find.text('A love that reaches first'), findsOneWidget);
      expect(find.text('Peace in the waiting'), findsOneWidget);
      expect(find.text('The quiet work of faith'), findsOneWidget);
      expect(find.text('First Grace'), findsOneWidget);
      expect(find.text('Quiet Trust'), findsNWidgets(2));
      expect(find.text('John 3:16'), findsOneWidget);
      expect(find.text('Rom 8:28'), findsOneWidget);
      expect(find.text('Phil 4:6–7'), findsOneWidget);
      expect(find.text('James 1:2–4'), findsOneWidget);

      expect(find.text('New Note'), findsOneWidget);
    });

    testWidgets(
      'renders Indonesian translations and plurals when locale is id',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(child: Application(locale: Locale('id'))),
        );
        await tester.pumpAndSettle();

        expect(find.text('Logos'), findsOneWidget);
        expect(find.text('Tersinkron'), findsOneWidget);
        expect(find.text('Cari catatan & ayat Alkitab'), findsOneWidget);
        expect(find.text('Semua'), findsOneWidget);
        expect(find.text('Terbaru'), findsOneWidget);
        expect(find.text('Berdasarkan Seri'), findsOneWidget);
        expect(find.text('Berdasarkan Tahun'), findsOneWidget);
        expect(find.text('Catatan Anda'), findsOneWidget);
        expect(find.text('24 catatan'), findsOneWidget);
        expect(find.text('Catatan Baru'), findsOneWidget);

        await tester.enterText(find.byType(FTextField), 'Phil 4:6');
        await tester.pump();

        expect(find.text('1 catatan'), findsOneWidget);

        await tester.enterText(find.byType(FTextField), 'nonexistent-query');
        await tester.pump();

        expect(find.text('0 catatan'), findsOneWidget);
        expect(find.text('Tidak Ada Catatan yang Cocok'), findsOneWidget);
        expect(
          find.text('Coba kata kunci lain atau ubah filter.'),
          findsOneWidget,
        );
        expect(find.text('Atur ulang filter'), findsOneWidget);
      },
    );

    testWidgets('shows Offline badge when isSynced is false', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: Application(home: NotesLibraryScreen(isSynced: false)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Offline'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.cloudOff), findsOneWidget);
      expect(find.text('Synced'), findsNothing);
    });

    testWidgets('filters notes by search query and resets from empty state', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(FTextField), 'Phil 4:6');
      await tester.pump();

      expect(find.text('1 note'), findsOneWidget);
      expect(find.text('Peace in the waiting'), findsOneWidget);
      expect(find.text('A love that reaches first'), findsNothing);

      await tester.enterText(find.byType(FTextField), 'nonexistent-query');
      await tester.pump();

      expect(find.text('0 notes'), findsOneWidget);
      expect(find.text('No Matching Notes'), findsOneWidget);
      expect(find.text('Reset filters'), findsOneWidget);

      await tester.tap(find.text('Reset filters'));
      await tester.pumpAndSettle();

      expect(find.text('24 notes'), findsOneWidget);
      expect(find.text('A love that reaches first'), findsOneWidget);
    });

    testWidgets('switches filter tabs to show recent or grouped notes', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Recent'));
      await tester.pumpAndSettle();

      expect(find.text('2 notes'), findsOneWidget);
      expect(find.text('A love that reaches first'), findsOneWidget);
      expect(find.text('Peace in the waiting'), findsOneWidget);
      expect(find.text('The quiet work of faith'), findsNothing);

      await tester.tap(find.text('By Series'));
      await tester.pumpAndSettle();

      expect(byTypeGroupHeader('First Grace'), findsOneWidget);
      expect(byTypeGroupHeader('Quiet Trust'), findsOneWidget);

      await tester.tap(find.text('By Year'));
      await tester.pumpAndSettle();

      expect(find.byType(NotesLibraryGroupHeader), findsOneWidget);
      expect(byTypeGroupHeader('2026'), findsOneWidget);
      expect(find.text('3 notes'), findsNWidgets(2));
      await tester.scrollUntilVisible(
        find.text('The quiet work of faith'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('The quiet work of faith'), findsOneWidget);
    });

    testWidgets(
      'shows empty library state with New Note CTA when notes empty',
      (tester) async {
        var newNoteTapped = false;

        await tester.pumpWidget(
          ProviderScope(
            child: Application(
              home: NotesLibraryScreen(
                notes: const [],
                onPressedNewNote: () => newNoteTapped = true,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('0 notes'), findsOneWidget);
        expect(find.text('No Sermon Notes Yet'), findsOneWidget);

        await tester.tap(find.text('New Note').first);
        await tester.pumpAndSettle();

        expect(newNoteTapped, isTrue);
      },
    );

    testWidgets(
      'does not render theme toggle or filter action in home header',
      (tester) async {
        await tester.pumpWidget(const ProviderScope(child: Application()));
        await tester.pumpAndSettle();

        expect(find.byIcon(FLucideIcons.moon), findsNothing);
        expect(find.byIcon(FLucideIcons.sun), findsNothing);
        expect(find.byIcon(FLucideIcons.slidersHorizontal), findsNothing);
      },
    );

    testWidgets('navigates to Sync & Settings screen from header settings', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Sync & Settings'));
      await tester.pumpAndSettle();

      expect(find.text('Sync & Settings'), findsOneWidget);
      expect(find.text('App Theme'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Your Notes'), findsOneWidget);
    });

    testWidgets('invokes settings, new note, and note callbacks', (
      tester,
    ) async {
      var settingsTapped = false;
      var newNoteTapped = false;
      NoteSummaryModel? tappedNote;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: NotesLibraryScreen(
              onPressedSettings: () => settingsTapped = true,
              onPressedNewNote: () => newNoteTapped = true,
              onPressedNote: ({required note}) => tappedNote = note,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Sync & Settings'));
      await tester.tap(find.text('New Note'));
      await tester.tap(find.text('A love that reaches first'));
      await tester.pumpAndSettle();

      expect(settingsTapped, isTrue);
      expect(newNoteTapped, isTrue);
      expect(tappedNote?.id, 'note-1');
    });

    testWidgets('hides scripture wrap when note has no references', (
      tester,
    ) async {
      const notes = [
        NoteSummaryModel(
          id: 'empty-refs',
          title: 'Unreferenced note',
          dateLabel: 'Nov 1, 2026',
          speaker: 'Ps. Daniel Hart',
          excerpt: 'Simple reflection.',
          scriptureReferences: [],
        ),
      ];

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(home: NotesLibraryScreen(notes: notes)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1 note'), findsOneWidget);
      expect(find.text('Unreferenced note'), findsOneWidget);
      expect(find.byType(Wrap), findsNothing);
    });

    testWidgets('applies cardStyle padding inside NotesLibraryNoteCard', (
      tester,
    ) async {
      const notes = [
        NoteSummaryModel(
          id: 'plain-note',
          title: 'Standalone note',
          dateLabel: 'Nov 1, 2026',
          speaker: 'Ps. Daniel Hart',
          excerpt: 'Simple reflection.',
          scriptureReferences: [],
        ),
      ];

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(home: NotesLibraryScreen(notes: notes)),
        ),
      );
      await tester.pumpAndSettle();

      final cardRect = tester.getRect(find.byType(NotesLibraryNoteCard).first);
      final titleRect = tester.getRect(find.text('Standalone note'));
      final theme = tester.widget<FTheme>(find.byType(FTheme)).data;
      final expectedPadding = theme.cardStyle.padding.resolve(.ltr);

      expect(titleRect.left - cardRect.left, expectedPadding.left);
      expect(titleRect.top - cardRect.top, expectedPadding.top);
    });

    testWidgets(
      'renders New Note floating button above bottom safe area at bottom-right',
      (tester) async {
        const bottomInset = 34.0;
        await tester.pumpWidget(
          const MediaQuery(
            data: MediaQueryData(padding: EdgeInsets.only(bottom: bottomInset)),
            child: ProviderScope(child: Application()),
          ),
        );
        await tester.pumpAndSettle();

        final buttonFinder = find.byType(NotesLibraryNewNoteButton);
        expect(buttonFinder, findsOneWidget);

        final screenRect = tester.getRect(find.byType(NotesLibraryScreen));
        final buttonRect = tester.getRect(buttonFinder);

        expect(screenRect.bottom - buttonRect.bottom, greaterThan(bottomInset));
      },
    );

    testWidgets('renders header settings action with touch-friendly target', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: Application()));
      await tester.pumpAndSettle();

      final theme = tester.widget<FTheme>(find.byType(FTheme)).data;
      final expectedSize = theme.typography.body.lg.fontSize!;

      final settingsIconSize = tester.getSize(
        find.byIcon(FLucideIcons.settings),
      );
      final settingsActionSize = tester.getSize(find.byType(FHeaderAction));

      expect(settingsIconSize.width, expectedSize);
      expect(settingsIconSize.height, expectedSize);
      expect(settingsActionSize.width, greaterThanOrEqualTo(48));
      expect(settingsActionSize.height, greaterThanOrEqualTo(48));
    });

    testWidgets('renders cleanly on 375px screen and in dark mode', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(375, 667));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(themeMode: .dark, locale: Locale('id')),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Logos'), findsOneWidget);
      expect(find.text('Tersinkron'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows primary dot left of title only for recent notes', (
      tester,
    ) async {
      const notes = [
        NoteSummaryModel(
          id: 'recent-note',
          title: 'Recent sermon',
          dateLabel: 'Nov 22, 2026',
          speaker: 'Ps. Daniel Hart',
          excerpt: 'Recent excerpt.',
          scriptureReferences: [],
          isRecent: true,
        ),
        NoteSummaryModel(
          id: 'older-note',
          title: 'Older sermon',
          dateLabel: 'Nov 1, 2026',
          speaker: 'Ps. Sarah Lee',
          excerpt: 'Older excerpt.',
          scriptureReferences: [],
        ),
      ];

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(home: NotesLibraryScreen(notes: notes)),
        ),
      );
      await tester.pumpAndSettle();

      final theme = tester.widget<FTheme>(find.byType(FTheme)).data;
      final recentCard = find.widgetWithText(
        NotesLibraryNoteCard,
        'Recent sermon',
      );
      final olderCard = find.widgetWithText(
        NotesLibraryNoteCard,
        'Older sermon',
      );

      bool isPrimaryDot(Widget widget) {
        if (widget is! DecoratedBox) {
          return false;
        }
        final decoration = widget.decoration;
        return decoration is BoxDecoration &&
            decoration.shape == BoxShape.circle &&
            decoration.color == theme.colors.primary;
      }

      final recentDotFinder = find.descendant(
        of: recentCard,
        matching: find.byWidgetPredicate(isPrimaryDot),
      );
      final olderDotFinder = find.descendant(
        of: olderCard,
        matching: find.byWidgetPredicate(isPrimaryDot),
      );

      expect(recentDotFinder, findsOneWidget);
      expect(olderDotFinder, findsNothing);

      final dotRect = tester.getRect(recentDotFinder);
      final titleRect = tester.getRect(find.text('Recent sermon'));
      expect(dotRect.right, lessThanOrEqualTo(titleRect.left));
    });
  });
}
