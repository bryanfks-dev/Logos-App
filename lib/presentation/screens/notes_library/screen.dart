import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:logos/core/constants/notes_library_defaults.dart';
import 'package:logos/core/enums/notes_library_filter.dart';
import 'package:logos/core/enums/search_result_filter.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/search_result_model.dart';
import 'package:logos/core/services/fts_search_service.dart';
import 'package:logos/presentation/providers/notes_library_provider.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';
import 'package:logos/presentation/screens/note_editor/screen.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_empty_state.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_filter_tabs.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_group_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_new_note_button.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_note_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_field.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_filter_tabs.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_result_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_summary_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_section_header.dart';
import 'package:logos/presentation/screens/sync_settings/screen.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

class NotesLibraryScreen extends HookConsumerWidget {
  const new({
    this.notes,
    this.notesFts,
    this.bibleFts,
    this.totalNotesCount,
    this.isSynced,
    this.onPressedSettings,
    this.onPressedNewNote,
    this.onPressedNote,
    super.key,
  });

  final List<NoteSummaryModel>? notes;
  final List<NotesFtsModel>? notesFts;
  final List<BibleFtsModel>? bibleFts;
  final int? totalNotesCount;
  final bool? isSynced;
  final VoidCallback? onPressedSettings;
  final VoidCallback? onPressedNewNote;
  final void Function({required NoteSummaryModel note})? onPressedNote;

  static List<NoteSummaryModel> _filterNotes({
    required List<NoteSummaryModel> notes,
    required NotesLibraryFilter filter,
  }) {
    final filteredByTab = switch (filter) {
      .all => notes,
      .recent => notes.where((note) => note.isRecent).toList(),
      .bySeries => notes,
      .byYear => notes,
    };

    final indexed = [
      for (var i = 0; i < filteredByTab.length; i++)
        (index: i, note: filteredByTab[i]),
    ]..sort(_compareByDateDescending);

    return [for (final entry in indexed) entry.note];
  }

  static int _compareByDateDescending(
    ({int index, NoteSummaryModel note}) a,
    ({int index, NoteSummaryModel note}) b,
  ) {
    final dateA = _parseNoteDate(a.note.dateLabel);
    final dateB = _parseNoteDate(b.note.dateLabel);
    if (dateA != null && dateB != null) {
      final comparison = dateB.compareTo(dateA);
      if (comparison != 0) {
        return comparison;
      }
    }

    return a.index.compareTo(b.index);
  }

  static DateTime? _parseNoteDate(String dateLabel) {
    try {
      return DateFormat('MMM d, y').parseLoose(dateLabel);
    } on FormatException {
      return null;
    }
  }

  static List<_LibraryListItem> _buildListItems({
    required BuildContext context,
    required List<NoteSummaryModel> notes,
    required NotesLibraryFilter filter,
  }) {
    if (notes.isEmpty) {
      return const [];
    }

    if (filter == .bySeries) {
      final standaloneLabel = context.translate(
        'notesLibrary.section.standaloneSeries',
        fallback: 'Standalone',
      );
      return _buildGroupedItems(
        notes: notes,
        icon: FLucideIcons.layers,
        fallbackGroup: standaloneLabel,
        keySelector: (note) {
          final series = note.series?.trim();
          if (series == null || series.isEmpty) {
            return standaloneLabel;
          }
          return series;
        },
        compareGroups: (a, b) {
          if (a == standaloneLabel) {
            return 1;
          }
          if (b == standaloneLabel) {
            return -1;
          }
          return a.toLowerCase().compareTo(b.toLowerCase());
        },
      );
    }

    if (filter == .byYear) {
      final unknownYearLabel = context.translate(
        'notesLibrary.section.unknownYear',
        fallback: 'Undated',
      );
      return _buildGroupedItems(
        notes: notes,
        icon: FLucideIcons.calendar,
        fallbackGroup: unknownYearLabel,
        keySelector: (note) => _extractYear(note.dateLabel) ?? unknownYearLabel,
        compareGroups: (a, b) {
          if (a == unknownYearLabel) {
            return 1;
          }
          if (b == unknownYearLabel) {
            return -1;
          }
          return b.compareTo(a);
        },
      );
    }

    return [for (final note in notes) _NoteCardItem(note: note)];
  }

  static List<_LibraryListItem> _buildGroupedItems({
    required List<NoteSummaryModel> notes,
    required IconData icon,
    required String fallbackGroup,
    required String Function(NoteSummaryModel note) keySelector,
    required int Function(String a, String b) compareGroups,
  }) {
    final grouped = <String, List<NoteSummaryModel>>{};
    for (final note in notes) {
      final key = keySelector(note);
      grouped.putIfAbsent(key, () => []).add(note);
    }

    final keys = grouped.keys.toList()..sort(compareGroups);
    final items = <_LibraryListItem>[];

    for (final key in keys) {
      final groupNotes = grouped[key] ?? const [];
      if (groupNotes.isEmpty) {
        continue;
      }

      items.add(
        _GroupHeaderItem(
          title: key.isEmpty ? fallbackGroup : key,
          count: groupNotes.length,
          icon: icon,
        ),
      );
      for (final note in groupNotes) {
        items.add(_NoteCardItem(note: note));
      }
    }

    return items;
  }

  static String? _extractYear(String dateLabel) {
    final match = RegExp(r'\b(\d{4})\b').firstMatch(dateLabel);
    return match?.group(1);
  }

  static int _resolveDisplayedCount({
    required List<NoteSummaryModel>? notes,
    required List<NoteSummaryModel> sourceNotes,
    required List<NoteSummaryModel> filteredNotes,
    required int? totalNotesCount,
    required NotesLibraryFilter selectedFilter,
    required String searchQuery,
  }) {
    final isUnfilteredDefault =
        searchQuery.trim().isEmpty && selectedFilter == .all;
    if (!isUnfilteredDefault) {
      return filteredNotes.length;
    }

    if (totalNotesCount != null) {
      return totalNotesCount;
    }

    if (notes == null) {
      final addedCount = sourceNotes.length - kSampleNotes.length;
      return kDefaultTotalNotesCount + (addedCount > 0 ? addedCount : 0);
    }

    return sourceNotes.length;
  }

  static NoteSummaryModel? _resolveNoteForSearchResult({
    required SearchResultModel result,
    required List<NoteSummaryModel> sourceNotes,
  }) {
    if (result.noteId == null) {
      return null;
    }

    for (final note in sourceNotes) {
      if (note.id == result.noteId || note.title == result.title) {
        return note;
      }
    }

    return NoteSummaryModel(
      id: result.noteId ?? result.id,
      title: result.title,
      dateLabel: result.dateLabel ?? '',
      speaker: result.speaker ?? '',
      excerpt: result.matchedContent,
      scriptureReferences: result.scriptureReference != null
          ? [result.scriptureReference!]
          : const [],
      isRecent: result.isRecent,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    final searchQuery = useState('');
    final selectedFilter = useState<NotesLibraryFilter>(.all);
    final selectedSearchFilter = useState<SearchResultFilter>(.everything);

    final effectiveSynced =
        isSynced ?? ref.watch(syncSettingsControllerProvider).isSynced;
    final libraryState = ref.watch(notesLibraryControllerProvider);
    final sourceNotes = notes ?? libraryState.notes;
    final sourceNotesFts = notesFts ?? kSampleNotesFts;
    final sourceBibleFts = bibleFts ?? kSampleBibleFts;
    final isSearching = searchQuery.value.trim().isNotEmpty;

    final filteredNotes = _filterNotes(
      notes: sourceNotes,
      filter: selectedFilter.value,
    );

    final notesById = <String, NoteSummaryModel>{
      for (final note in sourceNotes) note.id: note,
    };
    final searchResults = isSearching
        ? FtsSearchService.search(
            query: searchQuery.value,
            notesFts: sourceNotesFts,
            bibleFts: sourceBibleFts,
            filter: selectedSearchFilter.value,
            notesById: notesById,
          )
        : const <SearchResultModel>[];

    final displayedCount = _resolveDisplayedCount(
      notes: notes,
      sourceNotes: sourceNotes,
      filteredNotes: filteredNotes,
      totalNotesCount: totalNotesCount,
      selectedFilter: selectedFilter.value,
      searchQuery: searchQuery.value,
    );
    final countLabel = context.plural(
      'notesLibrary.section.notesCount',
      displayedCount,
    );
    final hasActiveFilters = isSearching || selectedFilter.value != .all;

    final listItems = _buildListItems(
      context: context,
      notes: filteredNotes,
      filter: selectedFilter.value,
    );

    void handleOnChangedSearch(TextEditingValue value) {
      searchQuery.value = value.text;
    }

    void handleOnPressedTab({required NotesLibraryFilter filter}) {
      selectedFilter.value = filter;
    }

    void handleOnPressedSearchTab({required SearchResultFilter filter}) {
      selectedSearchFilter.value = filter;
    }

    void handleOnPressedResetFilters() {
      searchController.clear();
      searchQuery.value = '';
      selectedFilter.value = .all;
      selectedSearchFilter.value = .everything;
    }

    void handleOnPressedSettings() {
      if (onPressedSettings != null) {
        onPressedSettings?.call();
        return;
      }

      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => const SyncSettingsScreen()),
      );
    }

    void handleOnPressedNewNote() {
      if (onPressedNewNote != null) {
        onPressedNewNote?.call();
        return;
      }

      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => const NoteEditorScreen()),
      );
    }

    void handleOnPressedNote({required NoteSummaryModel note}) {
      if (onPressedNote != null) {
        onPressedNote?.call(note: note);
        return;
      }

      final detail = ref
          .read(notesLibraryControllerProvider.notifier)
          .detailForNote(note);
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => NoteEditorScreen(
            noteId: detail.id,
            initialTitle: detail.title,
            initialPreacher: detail.preacher,
            initialDate: detail.dateLabel,
            initialSeries: detail.series ?? '',
            initialCategory: detail.category,
            initialTranslation: detail.translation,
            initialBody: detail.body,
            initialVerses: detail.verses,
          ),
        ),
      );
    }

    void handleOnPressedSearchResult({required SearchResultModel result}) {
      final resolvedNote = _resolveNoteForSearchResult(
        result: result,
        sourceNotes: sourceNotes,
      );
      if (resolvedNote != null) {
        handleOnPressedNote(note: resolvedNote);
      }
    }

    return FScaffold(
      header: NotesLibraryHeader(
        isSynced: effectiveSynced,
        onPressedSettings: handleOnPressedSettings,
      ),
      child: SafeArea(
        top: false,
        child: Stack(
          children: [
            CustomScrollView(
              keyboardDismissBehavior: .onDrag,
              slivers: [
                SliverPadding(
                  padding: const .only(top: Spacing.xs, bottom: Spacing.lg),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: .start,
                      spacing: Spacing.md,
                      children: [
                        NotesLibrarySearchField(
                          controller: searchController,
                          onChanged: handleOnChangedSearch,
                        ),
                        Builder(
                          builder: (context) {
                            if (isSearching) {
                              return NotesLibrarySearchFilterTabs(
                                selectedFilter: selectedSearchFilter.value,
                                onPressedFilter: handleOnPressedSearchTab,
                              );
                            }

                            return NotesLibraryFilterTabs(
                              selectedFilter: selectedFilter.value,
                              onPressedFilter: handleOnPressedTab,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const .only(bottom: Spacing.sm),
                  sliver: SliverToBoxAdapter(
                    child: Builder(
                      builder: (context) {
                        if (isSearching) {
                          return NotesLibrarySearchSummaryHeader(
                            matchCount: FtsSearchService.countTotalMatches(
                              searchResults,
                            ),
                            sermonCount: FtsSearchService.countUniqueNotes(
                              searchResults,
                            ),
                          );
                        }

                        return NotesLibrarySectionHeader(
                          title: context.translate(
                            'notesLibrary.section.yourNotes',
                            fallback: 'Your Notes',
                          ),
                          countLabel: countLabel,
                        );
                      },
                    ),
                  ),
                ),
                Builder(
                  builder: (context) {
                    if (isSearching) {
                      if (searchResults.isEmpty) {
                        return SliverFillRemaining(
                          hasScrollBody: false,
                          child: NotesLibraryEmptyState(
                            hasActiveFilters: true,
                            onPressedResetFilters: handleOnPressedResetFilters,
                            onPressedNewNote: handleOnPressedNewNote,
                          ),
                        );
                      }

                      return SliverPadding(
                        padding: const .only(bottom: Spacing.xl * 4),
                        sliver: SliverList.builder(
                          itemCount: searchResults.length,
                          itemBuilder: (context, index) {
                            final result = searchResults[index];
                            return Padding(
                              key: ValueKey(result.id),
                              padding: const .only(bottom: Spacing.md),
                              child: NotesLibrarySearchResultCard(
                                result: result,
                                query: searchQuery.value,
                                onPressed: () =>
                                    handleOnPressedSearchResult(result: result),
                              ),
                            );
                          },
                        ),
                      );
                    }

                    if (listItems.isEmpty) {
                      return SliverFillRemaining(
                        hasScrollBody: false,
                        child: NotesLibraryEmptyState(
                          hasActiveFilters: hasActiveFilters,
                          onPressedResetFilters: handleOnPressedResetFilters,
                          onPressedNewNote: handleOnPressedNewNote,
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: const .only(bottom: Spacing.xl * 4),
                      sliver: SliverList.builder(
                        itemCount: listItems.length,
                        itemBuilder: (context, index) {
                          final item = listItems[index];

                          return switch (item) {
                            _GroupHeaderItem(
                              :final title,
                              :final count,
                              :final icon,
                            ) =>
                              NotesLibraryGroupHeader(
                                key: ValueKey('group-$title'),
                                title: title,
                                countLabel: context.plural(
                                  'notesLibrary.section.notesCount',
                                  count,
                                ),
                                icon: icon,
                              ),
                            _NoteCardItem(:final note) => Padding(
                              key: ValueKey(note.id),
                              padding: const .only(bottom: Spacing.md),
                              child: NotesLibraryNoteCard(
                                note: note,
                                onPressed: () =>
                                    handleOnPressedNote(note: note),
                              ),
                            ),
                          };
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
            Positioned(
              right: Spacing.none,
              bottom: Spacing.lg,
              child: NotesLibraryNewNoteButton(
                onPressed: handleOnPressedNewNote,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

sealed class _LibraryListItem {
  const new();
}

final class _GroupHeaderItem extends _LibraryListItem {
  const new({required this.title, required this.count, required this.icon});

  final String title;
  final int count;
  final IconData icon;
}

final class _NoteCardItem extends _LibraryListItem {
  const new({required this.note});

  final NoteSummaryModel note;
}
