import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_verse_block.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('NoteEditorVerseBlock', () {
    testWidgets(
      'renders verse card with copy and remove without read chapter',
      (tester) async {
        var copied = false;
        var removed = false;

        await tester.pumpWidget(
          ProviderScope(
            child: Application(
              home: FScaffold(
                child: NoteEditorVerseBlock(
                  reference: 'John 3:16',
                  translation: 'KJV',
                  verseText:
                      'For God so loved the world, that he gave his only '
                      'begotten Son.',
                  onPressedCopy: () {
                    copied = true;
                  },
                  onPressedRemove: () {
                    removed = true;
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('John 3:16'), findsOneWidget);
        expect(find.text('KJV'), findsOneWidget);
        expect(find.text('Copy'), findsOneWidget);
        expect(find.text('Read chapter'), findsNothing);

        await tester.tap(find.text('Copy'));
        await tester.pumpAndSettle();
        expect(copied, isTrue);

        await tester.tap(find.byIcon(FLucideIcons.x));
        await tester.pumpAndSettle();
        expect(removed, isTrue);
      },
    );
  });
}
