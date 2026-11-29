import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/constants/note_editor_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/scripture_verse_model.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';

typedef NoteEditorInsertVerseCallback = void Function({
  required String reference,
  required String translation,
  required String text,
});

class NoteEditorInsertVerseSheet extends HookWidget {
  const new({
    required this.title,
    required this.verses,
    required this.translations,
    required this.initialTranslation,
    required this.onInserted,
    super.key,
  });

  final String title;
  final List<ScriptureVerseModel> verses;
  final List<String> translations;
  final String initialTranslation;
  final NoteEditorInsertVerseCallback onInserted;

  static Future<void> show({
    required BuildContext context,
    required NoteEditorInsertVerseCallback onInserted,
    List<ScriptureVerseModel> verses = kDefaultScriptureVerses,
    List<String> translations = kDefaultBibleTranslations,
    String initialTranslation = 'KJV',
  }) {
    final title = context.translate(
      'noteEditor.verse.insertTitle',
      fallback: 'Insert Scripture',
    );

    return showFSheet<void>(
      context: context,
      side: .btt,
      mainAxisMaxRatio: null,
      builder: (sheetContext) => NoteEditorInsertVerseSheet(
        title: title,
        verses: verses,
        translations: translations,
        initialTranslation: initialTranslation,
        onInserted:
            ({required reference, required translation, required text}) {
              onInserted(
                reference: reference,
                translation: translation,
                text: text,
              );
              Navigator.of(sheetContext).pop();
            },
      ),
    );
  }

  static List<String> _uniqueBooks(List<ScriptureVerseModel> verses) {
    final seen = <String>{};
    final books = <String>[];
    for (final item in verses) {
      if (seen.add(item.book)) {
        books.add(item.book);
      }
    }
    return books;
  }

  static List<int> _chaptersForBook({
    required List<ScriptureVerseModel> verses,
    required String? book,
  }) {
    if (book == null) {
      return const [];
    }

    final chapters = <int>{};
    for (final item in verses) {
      if (item.book == book) {
        chapters.add(item.chapter);
      }
    }
    return chapters.toList()..sort();
  }

  static List<int> _versesForChapter({
    required List<ScriptureVerseModel> verses,
    required String? book,
    required int? chapter,
  }) {
    if (book == null || chapter == null) {
      return const [];
    }

    final numbers = <int>{};
    for (final item in verses) {
      if (item.book == book && item.chapter == chapter) {
        numbers.add(item.verse);
      }
    }
    return numbers.toList()..sort();
  }

  static ScriptureVerseModel? _findFirstMatch({
    required List<ScriptureVerseModel> verses,
    required String query,
    required String translation,
  }) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return null;
    }

    for (final item in verses) {
      if (item.reference.toLowerCase() == normalized) {
        return item;
      }
    }

    for (final item in verses) {
      if (item.reference.toLowerCase().contains(normalized)) {
        return item;
      }
      final text = item.textForTranslation(translation).toLowerCase();
      if (text.contains(normalized)) {
        return item;
      }
    }

    return null;
  }

  static ScriptureVerseModel? _findBySelection({
    required List<ScriptureVerseModel> verses,
    required String? book,
    required int? chapter,
    required int? verse,
  }) {
    if (book == null || chapter == null || verse == null) {
      return null;
    }

    for (final item in verses) {
      if (item.book == book && item.chapter == chapter && item.verse == verse) {
        return item;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final defaultVerse = verses.firstOrNull;
    final resolvedInitialTranslation = translations.contains(initialTranslation)
        ? initialTranslation
        : (translations.firstOrNull ?? initialTranslation);

    final searchController = useTextEditingController();
    final searchQuery = useState('');
    final selectedBook = useState<String?>(defaultVerse?.book);
    final selectedChapter = useState<int?>(defaultVerse?.chapter);
    final selectedVerse = useState<int?>(defaultVerse?.verse);
    final selectedTranslation = useState<String>(resolvedInitialTranslation);

    final books = _uniqueBooks(verses);
    final chapters = _chaptersForBook(verses: verses, book: selectedBook.value);
    final verseNumbers = _versesForChapter(
      verses: verses,
      book: selectedBook.value,
      chapter: selectedChapter.value,
    );

    final trimmedQuery = searchQuery.value.trim();
    final matchedVerse = trimmedQuery.isNotEmpty
        ? _findFirstMatch(
            verses: verses,
            query: trimmedQuery,
            translation: selectedTranslation.value,
          )
        : _findBySelection(
            verses: verses,
            book: selectedBook.value,
            chapter: selectedChapter.value,
            verse: selectedVerse.value,
          );

    void handleOnChangedSearch(TextEditingValue value) {
      searchQuery.value = value.text;
      final match = _findFirstMatch(
        verses: verses,
        query: value.text,
        translation: selectedTranslation.value,
      );
      if (match == null) {
        return;
      }

      selectedBook.value = match.book;
      selectedChapter.value = match.chapter;
      selectedVerse.value = match.verse;
    }

    void handleOnChangedBook(String? book) {
      if (book == null) {
        return;
      }

      searchQuery.value = '';
      searchController.clear();
      selectedBook.value = book;

      final nextChapters = _chaptersForBook(verses: verses, book: book);
      final nextChapter = nextChapters.firstOrNull;
      selectedChapter.value = nextChapter;

      final nextVerses = _versesForChapter(
        verses: verses,
        book: book,
        chapter: nextChapter,
      );
      selectedVerse.value = nextVerses.firstOrNull;
    }

    void handleOnChangedChapter(int? chapter) {
      if (chapter == null) {
        return;
      }

      searchQuery.value = '';
      searchController.clear();
      selectedChapter.value = chapter;

      final nextVerses = _versesForChapter(
        verses: verses,
        book: selectedBook.value,
        chapter: chapter,
      );
      selectedVerse.value = nextVerses.firstOrNull;
    }

    void handleOnChangedVerse(int? verse) {
      if (verse == null) {
        return;
      }

      searchQuery.value = '';
      searchController.clear();
      selectedVerse.value = verse;
    }

    void handleOnPressedTranslation(String translation) {
      selectedTranslation.value = translation;
    }

    void handleOnPressedEmbed() {
      if (matchedVerse == null) {
        return;
      }

      final text = matchedVerse.textForTranslation(selectedTranslation.value);
      if (text.isEmpty) {
        return;
      }

      onInserted(
        reference: matchedVerse.reference,
        translation: selectedTranslation.value,
        text: text,
      );
    }

    final selectedCount = matchedVerse == null ? 0 : 1;
    final selectedCountLabel = context.plural(
      'noteEditor.verse.selectedCount',
      selectedCount,
    );
    final availabilityLabel = (matchedVerse?.isAvailableOffline ?? false)
        ? context.translate(
            'noteEditor.verse.availableOffline',
            fallback: 'Available offline',
          )
        : context.translate(
            'noteEditor.verse.unavailableOffline',
            fallback: 'Online only',
          );

    return AppSheet(
      title: title,
      child: Column(
        mainAxisSize: .min,
        children: [
          Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            spacing: Spacing.md,
            children: [
              FTextField(
                control: .managed(
                  controller: searchController,
                  onChange: handleOnChangedSearch,
                ),
                textInputAction: .search,
                clearable: (value) => value.text.isNotEmpty,
                hint: context.translate(
                  'noteEditor.verse.searchHint',
                  fallback: 'John 3:16',
                ),
                prefixBuilder: (context, style, variants) =>
                    FTextField.prefixIconBuilder(
                      context,
                      style,
                      variants,
                      Icon(
                        FLucideIcons.search,
                        color: variants.contains(FTextFieldVariant.focused)
                            ? theme.colors.primary
                            : theme.colors.mutedForeground,
                      ),
                    ),
              ),
              Row(
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    flex: 4,
                    child: FSelect<String>(
                      key: const ValueKey('insert-verse-book-select'),
                      size: .sm,
                      hint: context.translate(
                        'noteEditor.verse.bookLabel',
                        fallback: 'Book',
                      ),
                      control: .lifted(
                        value: selectedBook.value,
                        onChange: handleOnChangedBook,
                      ),
                      items: {for (final book in books) book: book},
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: FSelect<int>(
                      key: const ValueKey('insert-verse-chapter-select'),
                      size: .sm,
                      control: .lifted(
                        value: selectedChapter.value,
                        onChange: handleOnChangedChapter,
                      ),
                      items: {
                        for (final chapter in chapters)
                          context.translate(
                            'noteEditor.verse.chapterLabel',
                            params: {'chapter': '$chapter'},
                            fallback: 'Ch. $chapter',
                          ): chapter,
                      },
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: FSelect<int>(
                      key: const ValueKey('insert-verse-number-select'),
                      size: .sm,
                      hint: context.translate(
                        'noteEditor.verse.verseLabel',
                        fallback: 'Verse',
                      ),
                      control: .lifted(
                        value: selectedVerse.value,
                        onChange: handleOnChangedVerse,
                      ),
                      items: {
                        for (final number in verseNumbers) '$number': number,
                      },
                    ),
                  ),
                ],
              ),
              Row(
                spacing: Spacing.sm,
                children: [
                  Text(
                    context.translate(
                      'noteEditor.verse.translationLabel',
                      fallback: 'Translation',
                    ),
                    style: theme.typography.body.xs.copyWith(
                      color: theme.colors.mutedForeground,
                      fontWeight: .w600,
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: .horizontal,
                      clipBehavior: .none,
                      child: Row(
                        spacing: Spacing.xs,
                        children: [
                          for (final translation in translations)
                            _TranslationOptionButton(
                              key: ValueKey('translation-$translation'),
                              translation: translation,
                              isSelected:
                                  translation == selectedTranslation.value,
                              onPressed: () =>
                                  handleOnPressedTranslation(translation),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              _VersePreviewCard(
                verse: matchedVerse,
                translation: selectedTranslation.value,
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                spacing: Spacing.sm,
                children: [
                  Flexible(
                    child: Text(
                      selectedCountLabel,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: theme.typography.body.xs.copyWith(
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                  ),
                  Builder(
                    builder: (context) {
                      if (matchedVerse == null) {
                        return const SizedBox.shrink();
                      }

                      return Flexible(
                        child: Text(
                          availabilityLabel,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.typography.body.xs.copyWith(
                            color: matchedVerse.isAvailableOffline
                                ? theme.colors.foreground
                                : theme.colors.mutedForeground,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: Spacing.xl),
          SizedBox(
            width: double.infinity,
            child: FButton(
              onPress: matchedVerse == null ? null : handleOnPressedEmbed,
              child: Text(
                context.translate(
                  'noteEditor.verse.embedAction',
                  fallback: 'Embed Verse',
                ),
                style: theme.typography.body.sm.copyWith(
                  color: matchedVerse == null
                      ? theme.colors.disable(theme.colors.primaryForeground)
                      : theme.colors.primaryForeground,
                  fontWeight: .w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TranslationOptionButton extends StatelessWidget {
  const new({
    required this.translation,
    required this.isSelected,
    required this.onPressed,
    super.key,
  });

  final String translation;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FButton(
      mainAxisSize: .min,
      size: .sm,
      variant: isSelected ? .primary : .ghost,
      onPress: onPressed,
      child: Text(
        translation,
        style: theme.typography.body.xs.copyWith(
          color: isSelected
              ? theme.colors.primaryForeground
              : theme.colors.mutedForeground,
          fontWeight: isSelected ? .w600 : .w500,
        ),
      ),
    );
  }
}

class _VersePreviewCard extends StatelessWidget {
  const new({required this.verse, required this.translation});

  final ScriptureVerseModel? verse;
  final String translation;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Container(
      padding: const .all(Spacing.lg),
      decoration: BoxDecoration(
        color: theme.colors.card,
        borderRadius: theme.style.borderRadius.md,
        border: .all(
          color: theme.colors.border,
          width: theme.style.borderWidth,
        ),
      ),
      child: Builder(
        builder: (context) {
          final currentVerse = verse;
          if (currentVerse == null) {
            return Padding(
              padding: const .symmetric(vertical: Spacing.lg),
              child: Center(
                child: Text(
                  context.translate(
                    'noteEditor.verse.emptyPreview',
                    fallback: 'No matching scripture found',
                  ),
                  style: theme.typography.body.sm.copyWith(
                    color: theme.colors.mutedForeground,
                  ),
                ),
              ),
            );
          }

          return Column(
            crossAxisAlignment: .start,
            spacing: Spacing.md,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    child: Text(
                      currentVerse.reference,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: theme.typography.body.xs.copyWith(
                        color: theme.colors.foreground,
                        fontWeight: .w600,
                      ),
                    ),
                  ),
                  Text(
                    translation,
                    style: theme.typography.body.xs2.copyWith(
                      color: theme.colors.mutedForeground,
                      fontWeight: .w500,
                    ),
                  ),
                ],
              ),
              Text(
                '“${currentVerse.textForTranslation(translation)}”',
                style: theme.typography.display.sm.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: .w400,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
