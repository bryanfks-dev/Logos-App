import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_metadata_card.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('NoteEditorMetadataCard', () {
    testWidgets('opens calendar picker and updates date summary', (
      tester,
    ) async {
      final preacherController = TextEditingController();
      final dateController = TextEditingController();
      final seriesController = TextEditingController();
      addTearDown(preacherController.dispose);
      addTearDown(dateController.dispose);
      addTearDown(seriesController.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(0.75)),
                child: FScaffold(
                  child: NoteEditorMetadataCard(
                    preacherController: preacherController,
                    dateController: dateController,
                    seriesController: seriesController,
                    onPressedSelectPreacher: () {},
                    onPressedSelectSeries: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Preacher · Date · Series'));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('note-editor-date-field')),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const ValueKey('note-editor-date-field')));
      await tester.pumpAndSettle();

      expect(find.byType(FCalendar), findsOneWidget);

      final calendarRect = tester.getRect(find.byType(FCalendar));
      final todayButtonFinder = find.ancestor(
        of: find.text('Today'),
        matching: find.byType(FButton),
      );
      final todayButtonRect = tester.getRect(todayButtonFinder);
      expect(todayButtonRect.top, greaterThan(calendarRect.bottom));
      expect(todayButtonRect.width, closeTo(calendarRect.width - 24, 1));

      await tester.tap(find.text('15').last);
      await tester.pumpAndSettle();

      expect(dateController.text, isNotEmpty);
      expect(find.text(dateController.text), findsAtLeastNWidgets(1));
    });

    testWidgets('parses initial formatted date into FDateField', (
      tester,
    ) async {
      final preacherController = TextEditingController(text: 'Daniel Hart');
      final dateController = TextEditingController(text: 'Nov 22, 2026');
      final seriesController = TextEditingController(text: 'First Grace');
      addTearDown(preacherController.dispose);
      addTearDown(dateController.dispose);
      addTearDown(seriesController.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(0.75)),
                child: FScaffold(
                  child: NoteEditorMetadataCard(
                    preacherController: preacherController,
                    dateController: dateController,
                    seriesController: seriesController,
                    onPressedSelectPreacher: () {},
                    onPressedSelectSeries: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Daniel Hart · Nov 22, 2026 · First Grace'),
        findsOneWidget,
      );

      await tester.tap(find.text('Preacher · Date · Series'));
      await tester.pumpAndSettle();

      expect(find.text('Nov 22, 2026'), findsOneWidget);
    });

    testWidgets('triggers onPressedSelectPreacher when preacher field tapped', (
      tester,
    ) async {
      var tappedPreacher = false;
      final preacherController = TextEditingController();
      final dateController = TextEditingController();
      final seriesController = TextEditingController();
      addTearDown(preacherController.dispose);
      addTearDown(dateController.dispose);
      addTearDown(seriesController.dispose);

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: NoteEditorMetadataCard(
                preacherController: preacherController,
                dateController: dateController,
                seriesController: seriesController,
                onPressedSelectPreacher: () {
                  tappedPreacher = true;
                },
                onPressedSelectSeries: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Preacher · Date · Series'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey('note-editor-preacher-field')),
      );
      await tester.pumpAndSettle();

      expect(tappedPreacher, isTrue);
    });
  });
}
