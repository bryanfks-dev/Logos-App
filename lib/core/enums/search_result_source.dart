enum SearchResultSource {
  note(label: 'Note', translationKey: 'notesLibrary.searchResult.note'),
  verse(label: 'Verse', translationKey: 'notesLibrary.searchResult.verse');

  new({required this.label, required this.translationKey});

  final String label;
  final String translationKey;
}
