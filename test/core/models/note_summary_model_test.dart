import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('NoteSummaryModel', () {
    const sampleNote = NoteSummaryModel(
      id: 'note-1',
      title: 'A love that reaches first',
      dateLabel: 'Nov 22, 2026',
      speaker: 'Ps. Daniel Hart',
      excerpt: 'Grace meets us before we have the words.',
      scriptureReferences: ['John 3:16', 'Rom 8:28'],
      series: 'First Grace',
      book: 'John',
      isRecent: true,
    );

    test('matchesQuery returns true for empty or whitespace queries', () {
      expect(sampleNote.matchesQuery(''), isTrue);
      expect(sampleNote.matchesQuery('   '), isTrue);
    });

    test('matchesQuery matches title, speaker, excerpt, and scripture', () {
      expect(sampleNote.matchesQuery('reaches'), isTrue);
      expect(sampleNote.matchesQuery('DANIEL HART'), isTrue);
      expect(sampleNote.matchesQuery('grace meets'), isTrue);
      expect(sampleNote.matchesQuery('rom 8:28'), isTrue);
    });

    test('matchesQuery returns false when no fields match', () {
      expect(sampleNote.matchesQuery('Revelation'), isFalse);
    });

    test('supports JSON round-trip serialization', () {
      final json = sampleNote.toJson();
      final decoded = NoteSummaryModel.fromJson(json);

      expect(decoded, sampleNote);
    });

    test('fromSermonNote projects synced entity into summary card', () {
      final date = DateTime.utc(2026, 11, 22);
      final noteId = UuidValue.fromString(
        '0193748a-4e20-7b1c-8f30-1234567890ab',
      );
      final sermonNote = SermonNoteModel(
        id: noteId,
        title: 'A love that reaches first',
        sermonDate: date,
        plainText: 'Grace meets us before we have the words.',
        createdAt: date,
        updatedAt: date,
        preacher: PreacherModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ad'),
          name: 'Ps. Daniel Hart',
          createdAt: date,
          updatedAt: date,
        ),
        series: SermonSeriesModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ae'),
          name: 'First Grace',
          createdAt: date,
          updatedAt: date,
        ),
        verses: [
          NoteVerseModel(
            id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890af'),
            noteId: noteId,
            translation: 'ESV',
            bookId: 43,
            chapter: 3,
            verseStart: 16,
            displayRef: 'John 3:16',
            createdAt: date,
            updatedAt: date,
          ),
        ],
      );

      final summary = NoteSummaryModel.fromSermonNote(
        note: sermonNote,
        isRecent: true,
      );

      expect(summary.id, noteId.uuid);
      expect(summary.dateLabel, 'Nov 22, 2026');
      expect(summary.speaker, 'Ps. Daniel Hart');
      expect(summary.series, 'First Grace');
      expect(summary.scriptureReferences, ['John 3:16']);
      expect(summary.isRecent, isTrue);
    });
  });
}
