import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:intl/intl.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:logos/presentation/screens/note_editor/screen.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('NoteEditorScreen', () {
    testWidgets(
      'renders header, metadata, category, verse block, and toolbar',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: Application(
              home: NoteEditorScreen(
                initialTitle: 'A love that reaches first',
                initialPreacher: 'Daniel Hart',
                initialDate: 'Nov 22',
                initialSeries: 'The Way of Grace',
                initialCategory: 'Grace',
                initialBody:
                    'Grace meets us before we have the words. '
                    'We respond to love, not earn it.',
                initialVerses: [
                  NoteEditorVerseItem(
                    reference: 'John 3:16',
                    translation: 'KJV',
                    text:
                        'For God so loved the world, '
                        'that he gave his only begotten Son.',
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Note Editor'), findsOneWidget);
        expect(find.text('Saved Offline'), findsNothing);
        expect(find.text('KJV'), findsOneWidget);
        expect(find.text('Preacher · Date · Series'), findsOneWidget);
        expect(
          find.text('Daniel Hart · Nov 22 · The Way of Grace'),
          findsOneWidget,
        );
        expect(find.text('Category'), findsOneWidget);
        expect(find.text('Manage'), findsNothing);
        expect(find.text('Grace'), findsOneWidget);
        expect(find.text('A love that reaches first'), findsOneWidget);
        expect(find.text('John 3:16'), findsOneWidget);
        expect(find.text('Copy'), findsOneWidget);
        expect(find.text('Insert Verse'), findsOneWidget);
        expect(find.text('On this device. Ready when you are.'), findsNothing);
      },
    );

    testWidgets('expands metadata card and updates summary', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: NoteEditorScreen())),
      );
      await tester.pumpAndSettle();

      expect(find.text('Add preacher, date, and series'), findsOneWidget);

      await tester.tap(find.text('Preacher · Date · Series'));
      await tester.pumpAndSettle();

      expect(find.text('Preacher'), findsOneWidget);
      expect(find.text('Date'), findsOneWidget);
      expect(find.text('Series'), findsOneWidget);
      expect(find.text('Today'), findsNothing);

      await tester.tap(find.byKey(const ValueKey('note-editor-date-field')));
      await tester.pumpAndSettle();

      expect(find.text('Today'), findsOneWidget);

      await tester.tap(find.text('Today'));
      await tester.pumpAndSettle();

      final expectedToday = DateFormat.yMMMd().format(DateTime.now());
      expect(find.text(expectedToday), findsAtLeastNWidgets(1));
      expect(find.text('Today'), findsNothing);
    });

    testWidgets('picks and creates series via single bottom sheet', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: NoteEditorScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Preacher · Date · Series'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Select series'));
      await tester.pumpAndSettle();

      expect(find.text('Select Sermon Series'), findsOneWidget);
      expect(find.text('First Grace'), findsOneWidget);

      await tester.tap(find.text('First Grace'));
      await tester.pumpAndSettle();

      expect(find.text('First Grace'), findsAtLeastNWidgets(1));

      await tester.tap(find.text('First Grace').last);
      await tester.pumpAndSettle();

      expect(find.text('Select Sermon Series'), findsOneWidget);
      await tester.enterText(find.byType(EditableText).last, 'Living Hope');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      expect(find.text('Select Sermon Series'), findsNothing);
      expect(find.text('Living Hope'), findsAtLeastNWidgets(1));

      await tester.tap(find.text('Living Hope').last);
      await tester.pumpAndSettle();

      expect(find.text('Living Hope'), findsAtLeastNWidgets(2));
    });

    testWidgets('selects and adds category via single bottom sheet', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: NoteEditorScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Select category'));
      await tester.pumpAndSettle();

      expect(find.text('Select Note Category'), findsOneWidget);

      await tester.tap(find.text('Grace'));
      await tester.pumpAndSettle();

      expect(find.text('Grace'), findsOneWidget);

      await tester.tap(find.text('Grace'));
      await tester.pumpAndSettle();

      expect(find.text('Select Note Category'), findsOneWidget);
      await tester.enterText(find.byType(EditableText).last, 'Hope');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Hope').last);
      await tester.pumpAndSettle();

      expect(find.text('Hope'), findsOneWidget);
    });

    testWidgets('inserts a verse block via bottom sheet', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: NoteEditorScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Insert Verse'));
      await tester.pumpAndSettle();

      expect(find.text('Insert Scripture'), findsOneWidget);

      await tester.tap(find.text('Embed Verse'));
      await tester.pumpAndSettle();

      expect(find.text('John 3:16'), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget);
    });

    testWidgets(
      'inserts verse in the middle of note and removes it via button',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: Application(
              home: NoteEditorScreen(initialBody: 'First part.\nSecond part.'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final bodyEditable = tester.widget<EditableText>(
          find.byType(EditableText).last,
        );
        bodyEditable.controller.selection = const TextSelection.collapsed(
          offset: 'First part.'.length,
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Insert Verse'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Embed Verse'));
        await tester.pumpAndSettle();

        expect(find.text('First part.'), findsOneWidget);
        expect(find.text('Second part.'), findsOneWidget);
        expect(find.text('John 3:16'), findsOneWidget);

        final firstRect = tester.getRect(find.text('First part.'));
        final verseRect = tester.getRect(find.text('John 3:16'));
        final secondRect = tester.getRect(find.text('Second part.'));
        expect(firstRect.top, lessThan(verseRect.top));
        expect(verseRect.top, lessThan(secondRect.top));

        await tester.tap(find.bySemanticsLabel('Remove verse'));
        await tester.pumpAndSettle();

        expect(find.text('John 3:16'), findsNothing);
        expect(find.text('First part.\nSecond part.'), findsOneWidget);
      },
    );

    testWidgets('renders Indonesian translations when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: Application(locale: Locale('id'), home: NoteEditorScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Editor Catatan'), findsOneWidget);
      expect(find.text('Pengkhotbah · Tanggal · Seri'), findsOneWidget);
      expect(find.text('Kategori'), findsOneWidget);
      expect(find.text('Kelola'), findsNothing);
      expect(find.text('Sisipkan Ayat'), findsOneWidget);
      expect(find.text('Di perangkat ini. Siap kapan saja.'), findsNothing);
    });

    testWidgets('renders cleanly in dark mode on narrow 375px viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final container = ProviderContainer.test()
        ..read(themeModeControllerProvider.notifier).themeMode = .dark;

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const Application(
            home: NoteEditorScreen(
              initialTitle: 'A love that reaches first',
              initialPreacher: 'Daniel Hart',
              initialDate: 'Nov 22',
              initialSeries: 'The Way of Grace',
              initialCategory: 'Grace',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('navigates from NotesLibraryScreen New Note button', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: NotesLibraryScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('New Note'));
      await tester.pumpAndSettle();

      expect(find.byType(NoteEditorScreen), findsOneWidget);
      expect(find.text('Note Editor'), findsOneWidget);
    });

    testWidgets(
      'opens existing note from NotesLibraryScreen and syncs edits back',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(child: Application(home: NotesLibraryScreen())),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('A love that reaches first'));
        await tester.pumpAndSettle();

        expect(find.byType(NoteEditorScreen), findsOneWidget);
        expect(find.text('A love that reaches first'), findsOneWidget);
        expect(
          find.text('Ps. Daniel Hart · Nov 22, 2026 · First Grace'),
          findsOneWidget,
        );
        expect(find.text('Grace'), findsOneWidget);
        expect(find.text('John 3:16'), findsOneWidget);
        expect(find.text('Rom 8:28'), findsOneWidget);

        await tester.enterText(
          find.byType(EditableText).first,
          'Grace that finds us first',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.bySemanticsLabel('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(NotesLibraryScreen), findsOneWidget);
        expect(find.text('Grace that finds us first'), findsOneWidget);
        expect(find.text('A love that reaches first'), findsNothing);
      },
    );

    testWidgets(
      'creates new note in NoteEditorScreen and syncs to NotesLibraryScreen',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(child: Application(home: NotesLibraryScreen())),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('New Note'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(EditableText).first,
          'Anchored in Hope',
        );
        await tester.enterText(
          find.byType(EditableText).last,
          'Hope holds steady in every storm.',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.bySemanticsLabel('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(NotesLibraryScreen), findsOneWidget);
        expect(find.text('25 notes'), findsOneWidget);
        expect(find.text('Anchored in Hope'), findsOneWidget);
      },
    );

    testWidgets(
      'opens note detail in NoteEditorScreen when tapping search result',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(child: Application(home: NotesLibraryScreen())),
        );
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(FTextField), 'Phil 4:6');
        await tester.pumpAndSettle();

        await tester.tap(find.text('Peace in the waiting').first);
        await tester.pumpAndSettle();

        expect(find.byType(NoteEditorScreen), findsOneWidget);
        expect(find.text('Peace in the waiting'), findsOneWidget);
        expect(find.text('Phil 4:6–7'), findsOneWidget);
      },
    );
  });
}
