import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/constants/notes_library_defaults.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/presentation/providers/notes_library_provider.dart';
import 'package:logos/presentation/screens/note_editor/screen.dart';

void main() {
  group('NotesLibraryController', () {
    test('initializes with sample notes and resolved verse details', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final state = container.read(notesLibraryControllerProvider);
      expect(state.notes, kSampleNotes);

      final firstDetail = container
          .read(notesLibraryControllerProvider.notifier)
          .detailForNote(kSampleNotes.first);
      expect(firstDetail.id, 'note-1');
      expect(firstDetail.title, 'A love that reaches first');
      expect(firstDetail.preacher, 'Ps. Daniel Hart');
      expect(firstDetail.series, 'First Grace');
      expect(firstDetail.category, 'Grace');
      expect(firstDetail.verses.length, 2);
      expect(firstDetail.verses.first.reference, 'John 3:16');
      expect(firstDetail.verses.first.text, contains('For God so loved'));
      expect(firstDetail.verses[1].reference, 'Rom 8:28');
      expect(firstDetail.verses[1].text, contains('all things work together'));
    });

    test('updates existing note in place when saveNote is called', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container
          .read(notesLibraryControllerProvider.notifier)
          .saveNote(
            const NoteDetailData(
              id: 'note-1',
              title: 'Updated Grace Title',
              preacher: 'Ps. Sarah Lee',
              dateLabel: 'Nov 29, 2026',
              series: 'Quiet Trust',
              category: 'Faith',
              body: 'Updated sermon body.',
              verses: [
                NoteEditorVerseItem(
                  reference: 'Ephesians 2:8',
                  translation: 'KJV',
                  text: 'For by grace are ye saved through faith',
                ),
              ],
            ),
          );

      final state = container.read(notesLibraryControllerProvider);
      expect(state.notes.length, kSampleNotes.length);
      expect(state.notes.first.id, 'note-1');
      expect(state.notes.first.title, 'Updated Grace Title');
      expect(state.notes.first.speaker, 'Ps. Sarah Lee');
      expect(state.notes.first.dateLabel, 'Nov 29, 2026');
      expect(state.notes.first.series, 'Quiet Trust');
      expect(state.notes.first.category, 'Faith');
      expect(state.notes.first.excerpt, 'Updated sermon body.');
      expect(state.notes.first.scriptureReferences, ['Ephesians 2:8']);
    });

    test(
      'creates a new note with defaults when id is empty and fields blank',
      () {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        container
            .read(notesLibraryControllerProvider.notifier)
            .saveNote(
              const NoteDetailData(
                id: '',
                title: '',
                preacher: '',
                dateLabel: 'Nov 29, 2026',
                body: 'New note reflection.',
              ),
            );

        final state = container.read(notesLibraryControllerProvider);
        expect(state.notes.length, kSampleNotes.length + 1);
        expect(state.notes.first.title, 'Untitled Note');
        expect(state.notes.first.speaker, 'Unknown Speaker');
        expect(state.notes.first.excerpt, 'New note reflection.');
        expect(state.notes.first.isRecent, isTrue);
      },
    );

    test(
      'detailForNote builds fallback detail for custom NoteSummaryModel',
      () {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        const customNote = NoteSummaryModel(
          id: 'custom-1',
          title: 'Custom Note',
          dateLabel: 'Dec 1, 2026',
          speaker: 'Ps. Marcus Chen',
          excerpt: 'Custom excerpt.',
          scriptureReferences: ['Phil 4:6–7'],
        );

        final detail = container
            .read(notesLibraryControllerProvider.notifier)
            .detailForNote(customNote);
        expect(detail.id, 'custom-1');
        expect(detail.title, 'Custom Note');
        expect(detail.verses.length, 1);
        expect(detail.verses.first.reference, 'Phil 4:6–7');
        expect(detail.verses.first.translation, 'ESV');
      },
    );
  });
}
