import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_preacher_sheet.dart';
import 'package:logos/presentation/widgets/application.dart';

Widget _buildPreacherSheetHost({
  required List<String> preachers,
  required ValueChanged<String> onSelected,
  String? selectedPreacher,
  ValueChanged<String>? onCreatedPreacher,
  ValueChanged<String>? onDeletedPreacher,
  Locale? locale,
}) => ProviderScope(
  child: Application(
    locale: locale,
    home: FScaffold(
      child: Builder(
        builder: (context) => FButton(
          onPress: () => NoteEditorPreacherSheet.show(
            context: context,
            preachers: preachers,
            selectedPreacher: selectedPreacher,
            onSelected: onSelected,
            onCreatedPreacher: onCreatedPreacher,
            onDeletedPreacher: onDeletedPreacher,
          ),
          child: const Text('Open Sheet'),
        ),
      ),
    ),
  ),
);

void main() {
  group('NoteEditorPreacherSheet', () {
    testWidgets('selects an existing preacher', (tester) async {
      String? selected;

      await tester.pumpWidget(
        _buildPreacherSheetHost(
          preachers: const ['Daniel Hart', 'Sarah Jenkins'],
          selectedPreacher: 'Daniel Hart',
          onSelected: (preacher) {
            selected = preacher;
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Select Preacher'), findsOneWidget);
      expect(find.text('Daniel Hart'), findsOneWidget);
      expect(find.text('Sarah Jenkins'), findsOneWidget);

      await tester.tap(find.text('Sarah Jenkins'));
      await tester.pumpAndSettle();

      expect(selected, 'Sarah Jenkins');
    });

    testWidgets('adds a new preacher and selects it', (tester) async {
      String? created;
      String? selected;

      await tester.pumpWidget(
        _buildPreacherSheetHost(
          preachers: const ['Daniel Hart'],
          onCreatedPreacher: (preacher) {
            created = preacher;
          },
          onSelected: (preacher) {
            selected = preacher;
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(EditableText).first, 'Marcus Chen');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      expect(created, 'Marcus Chen');
      expect(selected, 'Marcus Chen');
    });

    testWidgets('deletes a preacher and shows empty state when list is empty', (
      tester,
    ) async {
      String? deleted;

      await tester.pumpWidget(
        _buildPreacherSheetHost(
          preachers: const ['Daniel Hart'],
          selectedPreacher: 'Daniel Hart',
          onDeletedPreacher: (preacher) {
            deleted = preacher;
          },
          onSelected: (_) {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey('delete-preacher-Daniel Hart')),
      );
      await tester.pumpAndSettle();

      expect(deleted, 'Daniel Hart');
      expect(find.text('Daniel Hart'), findsNothing);
      expect(find.text('No preachers yet. Add one above.'), findsOneWidget);
    });

    testWidgets('renders Indonesian translations when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildPreacherSheetHost(
          locale: const Locale('id'),
          preachers: const ['Daniel Hart'],
          onSelected: (_) {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Pilih Pengkhotbah'), findsOneWidget);
      expect(find.text('Tambah'), findsOneWidget);
    });
  });
}
