import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_series_sheet.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('NoteEditorSeriesSheet', () {
    testWidgets('picks an existing series and closes sheet', (tester) async {
      String? pickedSeries;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: Builder(
              builder: (context) => FButton(
                onPress: () => NoteEditorSeriesSheet.show(
                  context: context,
                  seriesList: const ['First Grace', 'Quiet Trust'],
                  selectedSeries: 'First Grace',
                  onSelected: (series) {
                    pickedSeries = series;
                  },
                ),
                child: const Text('Open Series'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Series'));
      await tester.pumpAndSettle();

      expect(find.text('Select Sermon Series'), findsOneWidget);
      expect(find.text('First Grace'), findsOneWidget);
      expect(find.text('Quiet Trust'), findsOneWidget);

      final fieldHeight = tester.getSize(find.byType(FTextField)).height;
      final buttonHeight = tester.getSize(find.byType(FButton).last).height;
      expect(buttonHeight, fieldHeight);

      await tester.tap(find.text('Quiet Trust'));
      await tester.pumpAndSettle();

      expect(pickedSeries, 'Quiet Trust');
      expect(find.text('Select Sermon Series'), findsNothing);
    });

    testWidgets('creates a new series, ignores empty input, and selects it', (
      tester,
    ) async {
      String? createdSeries;
      String? pickedSeries;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: Builder(
              builder: (context) => FButton(
                onPress: () => NoteEditorSeriesSheet.show(
                  context: context,
                  seriesList: const ['First Grace'],
                  selectedSeries: null,
                  onCreatedSeries: (series) {
                    createdSeries = series;
                  },
                  onSelected: (series) {
                    pickedSeries = series;
                  },
                ),
                child: const Text('Open Series'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Series'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(EditableText).last, '   ');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      expect(createdSeries, isNull);
      expect(find.text('Select Sermon Series'), findsOneWidget);

      await tester.enterText(find.byType(EditableText).last, '  Living Hope  ');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      expect(createdSeries, 'Living Hope');
      expect(pickedSeries, 'Living Hope');
      expect(find.text('Select Sermon Series'), findsNothing);
    });

    testWidgets('reuses existing series on case-insensitive match', (
      tester,
    ) async {
      String? createdSeries;
      String? pickedSeries;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: Builder(
              builder: (context) => FButton(
                onPress: () => NoteEditorSeriesSheet.show(
                  context: context,
                  seriesList: const ['First Grace'],
                  selectedSeries: null,
                  onCreatedSeries: (series) {
                    createdSeries = series;
                  },
                  onSelected: (series) {
                    pickedSeries = series;
                  },
                ),
                child: const Text('Open Series'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Series'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(EditableText).last, 'first grace');
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();

      expect(createdSeries, isNull);
      expect(pickedSeries, 'First Grace');
    });

    testWidgets('shows empty state and Indonesian copy when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            locale: const Locale('id'),
            home: Builder(
              builder: (context) => FButton(
                onPress: () => NoteEditorSeriesSheet.show(
                  context: context,
                  seriesList: const [],
                  selectedSeries: null,
                  onSelected: (_) {},
                ),
                child: const Text('Buka Seri'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Buka Seri'));
      await tester.pumpAndSettle();

      expect(find.text('Pilih Seri Khotbah'), findsOneWidget);
      expect(find.text('Buat'), findsOneWidget);
      expect(
        find.text('Belum ada seri. Buat seri baru di atas.'),
        findsOneWidget,
      );
    });
  });
}
