import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/constants/note_editor_defaults.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_insert_verse_sheet.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

Widget _buildSheetTestHost({
  required NoteEditorInsertVerseCallback onInserted,
  Locale? locale,
  ThemeMode? themeMode,
}) => ProviderScope(
  child: Application(
    locale: locale,
    themeMode: themeMode,
    home: FScaffold(
      child: Builder(
        builder: (context) => FButton(
          onPress: () => NoteEditorInsertVerseSheet.show(
            context: context,
            onInserted: onInserted,
          ),
          child: const Text('Open Sheet'),
        ),
      ),
    ),
  ),
);

void main() {
  group('NoteEditorInsertVerseSheet', () {
    testWidgets('renders initial scripture preview and embeds selected verse', (
      tester,
    ) async {
      String? insertedReference;
      String? insertedTranslation;
      String? insertedText;

      await tester.pumpWidget(
        _buildSheetTestHost(
          onInserted:
              ({required reference, required translation, required text}) {
                insertedReference = reference;
                insertedTranslation = translation;
                insertedText = text;
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Insert Scripture'), findsOneWidget);
      expect(tester.takeException(), isNull);
      expect(find.text('John'), findsOneWidget);
      expect(find.text('Ch. 3'), findsOneWidget);
      expect(find.text('16'), findsOneWidget);
      expect(find.text('Translation'), findsOneWidget);
      expect(find.text('KJV'), findsAtLeastNWidgets(1));
      expect(find.text('TB'), findsOneWidget);
      expect(find.text('ESV'), findsOneWidget);
      expect(find.text('John 3:16'), findsAtLeastNWidgets(1));
      expect(
        find.text(
          '“${kDefaultScriptureVerses.first.textForTranslation('KJV')}”',
        ),
        findsOneWidget,
      );
      expect(find.text('1 verse selected'), findsOneWidget);
      expect(find.text('Available offline'), findsOneWidget);

      await tester.tap(find.text('Embed Verse'));
      await tester.pumpAndSettle();

      expect(insertedReference, 'John 3:16');
      expect(insertedTranslation, 'KJV');
      expect(
        insertedText,
        kDefaultScriptureVerses.first.textForTranslation('KJV'),
      );
    });

    testWidgets('switches translation and embeds verse with new translation', (
      tester,
    ) async {
      String? insertedTranslation;
      String? insertedText;

      await tester.pumpWidget(
        _buildSheetTestHost(
          onInserted:
              ({required reference, required translation, required text}) {
                insertedTranslation = translation;
                insertedText = text;
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('TB'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          '“${kDefaultScriptureVerses.first.textForTranslation('TB')}”',
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Embed Verse'));
      await tester.pumpAndSettle();

      expect(insertedTranslation, 'TB');
      expect(
        insertedText,
        kDefaultScriptureVerses.first.textForTranslation('TB'),
      );
    });

    testWidgets('searches scripture by reference and handles no-match state', (
      tester,
    ) async {
      String? insertedReference;

      await tester.pumpWidget(
        _buildSheetTestHost(
          onInserted:
              ({required reference, required translation, required text}) {
                insertedReference = reference;
              },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(EditableText).first, 'Unknown 99:99');
      await tester.pumpAndSettle();

      expect(find.text('No matching scripture found'), findsOneWidget);
      expect(find.text('0 verses selected'), findsOneWidget);

      await tester.tap(find.text('Embed Verse'));
      await tester.pumpAndSettle();
      expect(insertedReference, isNull);

      await tester.enterText(find.byType(EditableText).first, 'Romans 8:1');
      await tester.pumpAndSettle();

      expect(find.text('Romans'), findsOneWidget);
      expect(find.text('Ch. 8'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('Romans 8:1'), findsAtLeastNWidgets(1));

      await tester.tap(find.text('Embed Verse'));
      await tester.pumpAndSettle();

      expect(insertedReference, 'Romans 8:1');
    });

    testWidgets('selects book from dropdown and updates preview', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSheetTestHost(
          onInserted: ({
            required reference,
            required translation,
            required text,
          }) {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('insert-verse-book-select')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Psalms').last);
      await tester.pumpAndSettle();

      expect(find.text('Psalms 23:1'), findsOneWidget);
      expect(find.text('Ch. 23'), findsOneWidget);
    });

    testWidgets('renders Indonesian translations when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSheetTestHost(
          locale: const Locale('id'),
          onInserted: ({
            required reference,
            required translation,
            required text,
          }) {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Sisipkan Ayat'), findsOneWidget);
      expect(find.text('Terjemahan'), findsOneWidget);
      expect(find.text('1 ayat dipilih'), findsOneWidget);
      expect(find.text('Tersedia luring'), findsOneWidget);
      expect(find.text('Sematkan Ayat'), findsOneWidget);
    });

    testWidgets('renders cleanly in dark mode on narrow 375px viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildSheetTestHost(
          themeMode: .dark,
          onInserted: ({
            required reference,
            required translation,
            required text,
          }) {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Insert Scripture'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
