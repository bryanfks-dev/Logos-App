enum SearchResultFilter {
  everything(
    label: 'Everything',
    translationKey: 'notesLibrary.searchFilters.everything',
  ),
  notes(label: 'Notes', translationKey: 'notesLibrary.searchFilters.notes'),
  scripture(
    label: 'Scripture',
    translationKey: 'notesLibrary.searchFilters.scripture',
  );

  new({required this.label, required this.translationKey});

  final String label;
  final String translationKey;
}
