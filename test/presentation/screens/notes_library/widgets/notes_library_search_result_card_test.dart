import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/enums/search_result_source.dart';
import 'package:logos/core/models/search_result_model.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_note_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_result_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/search_highlighted_text.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('NotesLibrarySearchResultCard', () {
    testWidgets(
      'matches NoteCard layout with chevron, excerpt, and scripture tags',
      (tester) async {
        var pressed = false;
        const result = SearchResultModel(
          id: 'note-1',
          source: SearchResultSource.note,
          title: 'A love that reaches first',
          matchedContent:
              'Grace meets us before we have the words. We respond to love.',
          noteId: 'note-1',
          dateLabel: 'Nov 22',
          speaker: 'Daniel Hart',
          scriptureReference: 'John 3:16',
          isRecent: true,
        );

        await tester.pumpWidget(
          ProviderScope(
            child: Application(
              home: FScaffold(
                child: NotesLibrarySearchResultCard(
                  result: result,
                  query: 'love',
                  onPressed: () {
                    pressed = true;
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byIcon(FLucideIcons.chevronRight), findsOneWidget);
        expect(find.text('Nov 22 · Daniel Hart'), findsOneWidget);
        expect(find.text('Note'), findsOneWidget);
        expect(find.byType(NoteScriptureTags), findsOneWidget);
        expect(find.text('John 3:16'), findsOneWidget);
        expect(find.byType(SearchHighlightedText), findsNWidgets(2));

        await tester.tap(find.byType(NotesLibrarySearchResultCard));
        await tester.pumpAndSettle();
        expect(pressed, isTrue);
      },
    );

    testWidgets('hides empty excerpt and scripture tags when absent', (
      tester,
    ) async {
      const result = SearchResultModel(
        id: 'verse-1',
        source: SearchResultSource.verse,
        title: 'John 3:16 · KJV',
        matchedContent: '',
      );

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: NotesLibrarySearchResultCard(
                result: result,
                query: 'John',
                onPressed: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Verse'), findsOneWidget);
      expect(find.byType(SearchHighlightedText), findsOneWidget);
      expect(find.byType(FBadge), findsNothing);
    });
  });
}
