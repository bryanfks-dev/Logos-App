import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/core/models/gathering_model.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:uuid/uuid.dart';

const int kDefaultTotalNotesCount = 24;

const List<NoteSummaryModel> kSampleNotes = [
  NoteSummaryModel(
    id: 'note-1',
    title: 'A love that reaches first',
    dateLabel: 'Nov 22, 2026',
    speaker: 'Ps. Daniel Hart',
    excerpt:
        'Grace meets us before we have the words.\n'
        'We respond to love, not earn it.',
    scriptureReferences: ['John 3:16', 'Rom 8:28'],
    series: 'First Grace',
    category: 'Grace',
    book: 'John',
    isRecent: true,
  ),
  NoteSummaryModel(
    id: 'note-2',
    title: 'Peace in the waiting',
    dateLabel: 'Nov 15, 2026',
    speaker: 'Ps. Daniel Hart',
    excerpt:
        'Waiting is not wasted time. God is at\n'
        'work in the spaces we cannot see.',
    scriptureReferences: ['Phil 4:6–7'],
    series: 'Quiet Trust',
    category: 'Faith',
    book: 'Philippians',
    isRecent: true,
  ),
  NoteSummaryModel(
    id: 'note-3',
    title: 'The quiet work of faith',
    dateLabel: 'Nov 8, 2026',
    speaker: 'Ps. Sarah Lee',
    excerpt:
        'Faithfulness begins in small, ordinary\n'
        'moments. Keep showing up.',
    scriptureReferences: ['James 1:2–4'],
    series: 'Quiet Trust',
    category: 'Discipleship',
    book: 'James',
  ),
];

final DateTime _kSampleTimestamp = DateTime.utc(2026, 11, 22, 9);

final List<NotesFtsModel> kSampleNotesFts = [
  NotesFtsModel(
    noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000101'),
    title: 'A love that reaches first',
    preacherName: 'Ps. Daniel Hart',
    plainText: 'Grace meets us first. We respond to love, not earn it.',
    note: SermonNoteModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000101'),
      title: 'A love that reaches first',
      sermonDate: DateTime.utc(2026, 11, 22),
      plainText: 'Grace meets us first. We respond to love, not earn it.',
      gathering: GatheringModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000501'),
        name: 'Grace',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      series: SermonSeriesModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000601'),
        name: 'First Grace',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      preacher: PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000201'),
        name: 'Ps. Daniel Hart',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      verses: [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000301'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000101'),
          translation: 'KJV',
          bookId: 43,
          chapter: 3,
          verseStart: 16,
          displayRef: 'John 3:16 · KJV',
          createdAt: _kSampleTimestamp,
          updatedAt: _kSampleTimestamp,
        ),
      ],
      createdAt: _kSampleTimestamp,
      updatedAt: _kSampleTimestamp,
    ),
  ),
  NotesFtsModel(
    noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000102'),
    title: 'Peace in the waiting',
    preacherName: 'Ps. Daniel Hart',
    plainText:
        'Waiting is not wasted time. '
        'God is at work in the spaces we cannot see.',
    note: SermonNoteModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000102'),
      title: 'Peace in the waiting',
      sermonDate: DateTime.utc(2026, 11, 15),
      plainText:
          'Waiting is not wasted time. '
          'God is at work in the spaces we cannot see.',
      gathering: GatheringModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000502'),
        name: 'Faith',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      series: SermonSeriesModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000603'),
        name: 'Quiet Trust',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      preacher: PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000201'),
        name: 'Ps. Daniel Hart',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      verses: [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000302'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000102'),
          translation: 'ESV',
          bookId: 50,
          chapter: 4,
          verseStart: 6,
          verseEnd: 7,
          displayRef: 'Phil 4:6–7',
          createdAt: _kSampleTimestamp,
          updatedAt: _kSampleTimestamp,
        ),
      ],
      createdAt: _kSampleTimestamp,
      updatedAt: _kSampleTimestamp,
    ),
  ),
  NotesFtsModel(
    noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000103'),
    title: 'The quiet work of faith',
    preacherName: 'Ps. Sarah Lee',
    plainText:
        'Faithfulness begins in small, ordinary moments. Keep showing up.',
    note: SermonNoteModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000103'),
      title: 'The quiet work of faith',
      sermonDate: DateTime.utc(2026, 11, 8),
      plainText:
          'Faithfulness begins in small, ordinary moments. Keep showing up.',
      gathering: GatheringModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000503'),
        name: 'Discipleship',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      series: SermonSeriesModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000603'),
        name: 'Quiet Trust',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      preacher: PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000202'),
        name: 'Ps. Sarah Lee',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      verses: [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000303'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000103'),
          translation: 'ESV',
          bookId: 59,
          chapter: 1,
          verseStart: 2,
          verseEnd: 4,
          displayRef: 'James 1:2–4',
          createdAt: _kSampleTimestamp,
          updatedAt: _kSampleTimestamp,
        ),
      ],
      createdAt: _kSampleTimestamp,
      updatedAt: _kSampleTimestamp,
    ),
  ),
  NotesFtsModel(
    noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000104'),
    title: 'Love in the ordinary',
    preacherName: 'Ps. Daniel Hart',
    plainText:
        'Love is a practice, not just a feeling. '
        'Begin with the person in front of you.',
    note: SermonNoteModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000104'),
      title: 'Love in the ordinary',
      sermonDate: DateTime.utc(2026, 10, 11),
      plainText:
          'Love is a practice, not just a feeling. '
          'Begin with the person in front of you.',
      preacher: PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000201'),
        name: 'Ps. Daniel Hart',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      verses: [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000304'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000104'),
          translation: 'ESV',
          bookId: 46,
          chapter: 13,
          verseStart: 4,
          displayRef: '1 Corinthians 13:4',
          createdAt: _kSampleTimestamp,
          updatedAt: _kSampleTimestamp,
        ),
      ],
      createdAt: _kSampleTimestamp,
      updatedAt: _kSampleTimestamp,
    ),
  ),
  NotesFtsModel(
    noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000105'),
    title: 'Rooted and grounded',
    preacherName: 'Ps. Sarah Lee',
    plainText: 'Anchored in grace and steady in every season.',
    note: SermonNoteModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000105'),
      title: 'Rooted and grounded',
      sermonDate: DateTime.utc(2026, 10, 25),
      plainText: 'Anchored in grace and steady in every season.',
      gathering: GatheringModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000501'),
        name: 'Grace',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      series: SermonSeriesModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000602'),
        name: 'The Way of Grace',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      preacher: PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000202'),
        name: 'Ps. Sarah Lee',
        createdAt: _kSampleTimestamp,
        updatedAt: _kSampleTimestamp,
      ),
      verses: [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000305'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000105'),
          translation: 'KJV',
          bookId: 49,
          chapter: 3,
          verseStart: 17,
          displayRef: 'Ephesians 3:17 · KJV',
          createdAt: _kSampleTimestamp,
          updatedAt: _kSampleTimestamp,
        ),
      ],
      createdAt: _kSampleTimestamp,
      updatedAt: _kSampleTimestamp,
    ),
  ),
];

final List<BibleFtsModel> kSampleBibleFts = [
  BibleFtsModel(
    verseId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000401'),
    translation: 'KJV',
    displayRef: 'Ephesians 3:17',
    text: '"That ye, being rooted and grounded in love..."',
  ),
  BibleFtsModel(
    verseId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000402'),
    translation: 'ESV',
    displayRef: 'Phil 4:6–7',
    text:
        'Do not be anxious about anything, but in everything by prayer and '
        'supplication with thanksgiving let your requests be made known to '
        'God.',
  ),
];
