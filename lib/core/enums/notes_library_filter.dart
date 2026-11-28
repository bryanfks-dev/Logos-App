enum NotesLibraryFilter {
  all(label: 'All', translationKey: 'notesLibrary.filters.all'),
  recent(label: 'Recent', translationKey: 'notesLibrary.filters.recent'),
  bySeries(label: 'By Series', translationKey: 'notesLibrary.filters.bySeries'),
  byYear(label: 'By Year', translationKey: 'notesLibrary.filters.byYear');

  new({required this.label, required this.translationKey});

  final String label;
  final String translationKey;
}
