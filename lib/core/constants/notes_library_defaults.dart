import 'package:logos/core/models/note_summary_model.dart';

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
    book: 'James',
  ),
];
