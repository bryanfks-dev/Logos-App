enum SearchResultFilter {
  all(label: 'All', translationKey: 'notesLibrary.searchFilters.all'),
  notes(label: 'Notes', translationKey: 'notesLibrary.searchFilters.notes'),
  scripture(
    label: 'Scripture',
    translationKey: 'notesLibrary.searchFilters.scripture',
  );

  new({required this.label, required this.translationKey});

  final String label;
  final String translationKey;
}
