import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/enums/search_result_filter.dart';
import 'package:logos/core/enums/search_result_source.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/core/models/gathering_model.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:logos/core/services/fts_search_service.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('FtsSearchService', () {
    final now = DateTime.utc(2026, 10, 25);
    final noteId1 = UuidValue.fromString(
      '0193748a-4e20-7b1c-8f30-000000000101',
    );
    final noteId2 = UuidValue.fromString(
      '0193748a-4e20-7b1c-8f30-000000000102',
    );
    final noteId3 = UuidValue.fromString(
      '0193748a-4e20-7b1c-8f30-000000000103',
    );
    final verseId1 = UuidValue.fromString(
      '0193748a-4e20-7b1c-8f30-000000000401',
    );

    final notesFts = [
      NotesFtsModel(
        noteId: noteId1,
        title: 'A love that reaches first',
        preacherName: 'Ps. Daniel Hart',
        plainText: 'Grace meets us first. We respond to love, not earn it.',
      ),
      NotesFtsModel(
        noteId: noteId2,
        title: 'Peace in the waiting',
        preacherName: 'Ps. Sarah Lee',
        plainText: 'Waiting is not wasted time.',
      ),
      NotesFtsModel(
        noteId: noteId3,
        title: 'Rooted and grounded',
        preacherName: 'Ps. Sarah Lee',
        plainText: 'Anchored in grace.',
        note: SermonNoteModel(
          id: noteId3,
          title: 'Rooted and grounded',
          sermonDate: now,
          gathering: GatheringModel(
            id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000501'),
            name: 'Grace',
            createdAt: now,
            updatedAt: now,
          ),
          series: SermonSeriesModel(
            id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000601'),
            name: 'The Way of Grace',
            createdAt: now,
            updatedAt: now,
          ),
          preacher: PreacherModel(
            id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000202'),
            name: 'Ps. Sarah Lee',
            createdAt: now,
            updatedAt: now,
          ),
          verses: [
            NoteVerseModel(
              id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000303'),
              noteId: noteId3,
              translation: 'KJV',
              bookId: 49,
              chapter: 3,
              verseStart: 17,
              displayRef: 'Ephesians 3:17 · KJV',
              createdAt: now,
              updatedAt: now,
            ),
          ],
          createdAt: now,
          updatedAt: now,
        ),
      ),
    ];

    final bibleFts = [
      BibleFtsModel(
        verseId: verseId1,
        translation: 'KJV',
        displayRef: 'Ephesians 3:17',
        text: '"That ye, being rooted and grounded in love..."',
      ),
    ];

    test('returns empty list for empty or whitespace query', () {
      final results = FtsSearchService.search(
        query: '   ',
        notesFts: notesFts,
        bibleFts: bibleFts,
      );

      expect(results, isEmpty);
    });

    test('searches both notes_fts and bible_fts and renders verse matches '
        'as their linked note card with verse content', () {
      final results = FtsSearchService.search(
        query: 'love',
        notesFts: notesFts,
        bibleFts: bibleFts,
        notesById: {
          noteId1.uuid: const NoteSummaryModel(
            id: '0193748a-4e20-7b1c-8f30-000000000101',
            title: 'A love that reaches first',
            dateLabel: 'Nov 22, 2026',
            speaker: 'Ps. Daniel Hart',
            excerpt: 'ignored',
            series: 'First Grace',
            category: 'Grace',
            scriptureReferences: ['John 3:16 · KJV'],
          ),
        },
      );

      expect(results, hasLength(2));
      expect(results[0].source, SearchResultSource.note);
      expect(results[0].matchCount, 2);
      expect(results[0].dateLabel, 'Nov 22, 2026');
      expect(results[0].series, 'First Grace');
      expect(results[0].category, 'Grace');
      expect(results[0].scriptureReference, 'John 3:16 · KJV');
      expect(results[1].source, SearchResultSource.verse);
      expect(results[1].noteId, noteId3.uuid);
      expect(results[1].title, 'Rooted and grounded');
      expect(results[1].speaker, 'Ps. Sarah Lee');
      expect(results[1].dateLabel, 'Oct 25, 2026');
      expect(results[1].series, 'The Way of Grace');
      expect(results[1].category, 'Grace');
      expect(
        results[1].matchedContent,
        '"That ye, being rooted and grounded in love..."',
      );
      expect(results[1].matchCount, 1);
      expect(results[1].scriptureReference, 'Ephesians 3:17 · KJV');
      expect(FtsSearchService.countTotalMatches(results), 2);
      expect(FtsSearchService.countUniqueNotes(results), 2);
    });

    test('filters results by notes or scripture', () {
      final notesOnly = FtsSearchService.search(
        query: 'love',
        notesFts: notesFts,
        bibleFts: bibleFts,
        filter: SearchResultFilter.notes,
      );
      final scriptureOnly = FtsSearchService.search(
        query: 'love',
        notesFts: notesFts,
        bibleFts: bibleFts,
        filter: SearchResultFilter.scripture,
      );

      expect(notesOnly, hasLength(1));
      expect(notesOnly.single.source, SearchResultSource.note);
      expect(scriptureOnly, hasLength(1));
      expect(scriptureOnly.single.source, SearchResultSource.verse);
    });

    test('does not match NoteSummaryModel fields absent from FTS', () {
      final results = FtsSearchService.search(
        query: 'only-in-summary',
        notesFts: notesFts,
        bibleFts: bibleFts,
        notesById: {
          noteId2.uuid: const NoteSummaryModel(
            id: '0193748a-4e20-7b1c-8f30-000000000102',
            title: 'Peace in the waiting',
            dateLabel: 'Nov 15, 2026',
            speaker: 'Ps. Sarah Lee',
            excerpt: 'only-in-summary',
            scriptureReferences: ['Phil 4:6–7'],
          ),
        },
      );

      expect(results, isEmpty);
    });

    test('deduplicates by noteId preferring note match when keyword exists '
        'in both note and verse', () {
      final sharedBibleFts = [
        BibleFtsModel(
          verseId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000402'),
          translation: 'KJV',
          displayRef: 'John 3:16',
          text: 'For God so loved the world...',
        ),
        ...bibleFts,
      ];

      final results = FtsSearchService.search(
        query: 'love',
        notesFts: notesFts,
        bibleFts: sharedBibleFts,
        notesById: {
          noteId1.uuid: const NoteSummaryModel(
            id: '0193748a-4e20-7b1c-8f30-000000000101',
            title: 'A love that reaches first',
            dateLabel: 'Nov 22, 2026',
            speaker: 'Ps. Daniel Hart',
            excerpt: 'ignored',
            scriptureReferences: ['John 3:16'],
          ),
        },
      );

      expect(results, hasLength(2));
      expect(results[0].noteId, noteId1.uuid);
      expect(results[0].source, SearchResultSource.note);
      expect(results[0].matchCount, 3);
      expect(results[1].noteId, noteId3.uuid);
      expect(results[1].source, SearchResultSource.verse);
    });

    test('countTotalMatches counts matched results rather than substring '
        'occurrences', () {
      final results = FtsSearchService.search(
        query: 'a',
        notesFts: notesFts,
        bibleFts: bibleFts,
      );

      expect(results, hasLength(3));
      expect(FtsSearchService.countTotalMatches(results), 3);
      expect(FtsSearchService.countUniqueNotes(results), 3);
    });

    test('deduplicates verse matches when notesById uses a different id '
        'for the same note title', () {
      final philBibleFts = [
        BibleFtsModel(
          verseId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000403'),
          translation: 'ESV',
          displayRef: 'Phil 4:6–7',
          text:
              'Do not be anxious about anything, but in everything by prayer.',
        ),
      ];

      final results = FtsSearchService.search(
        query: 'y',
        notesFts: [notesFts[1]],
        bibleFts: philBibleFts,
        notesById: {
          'note-2': const NoteSummaryModel(
            id: 'note-2',
            title: 'Peace in the waiting',
            dateLabel: 'Nov 15, 2026',
            speaker: 'Ps. Sarah Lee',
            excerpt: 'Waiting is not wasted time.',
            series: 'Quiet Trust',
            category: 'Faith',
            scriptureReferences: ['Phil 4:6–7'],
          ),
        },
      );

      expect(results, hasLength(1));
      expect(results.single.noteId, 'note-2');
      expect(results.single.series, 'Quiet Trust');
      expect(results.single.category, 'Faith');
    });
  });
}
