import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:logos/core/constants/notes_library_defaults.dart';
import 'package:logos/core/enums/notes_library_filter.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_empty_state.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_filter_tabs.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_group_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_header.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_new_note_button.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_note_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_search_field.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_section_header.dart';
import 'package:logos/presentation/screens/sync_settings/screen.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

class NotesLibraryScreen extends HookConsumerWidget {
  const new({
    this.notes,
    this.totalNotesCount,
    this.isSynced,
    this.onPressedSettings,
    this.onPressedNewNote,
    this.onPressedNote,
    super.key,
  });

  final List<NoteSummaryModel>? notes;
  final int? totalNotesCount;
  final bool? isSynced;
  final VoidCallback? onPressedSettings;
  final VoidCallback? onPressedNewNote;
  final void Function({required NoteSummaryModel note})? onPressedNote;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    final searchQuery = useState('');
    final selectedFilter = useState<NotesLibraryFilter>(.all);

    final effectiveSynced =
        isSynced ?? ref.watch(syncSettingsControllerProvider).isSynced;
    final sourceNotes = notes ?? kSampleNotes;
    final filteredNotes = _filterNotes(
      notes: sourceNotes,
      filter: selectedFilter.value,
      query: searchQuery.value,
    );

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
    final hasActiveFilters =
        searchQuery.value.trim().isNotEmpty || selectedFilter.value != .all;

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

    void handleOnPressedResetFilters() {
      searchController.clear();
      searchQuery.value = '';
      selectedFilter.value = .all;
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
      onPressedNewNote?.call();
    }

    void handleOnPressedNote({required NoteSummaryModel note}) {
      onPressedNote?.call(note: note);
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
                        NotesLibraryFilterTabs(
                          selectedFilter: selectedFilter.value,
                          onPressedFilter: handleOnPressedTab,
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const .only(bottom: Spacing.sm),
                  sliver: SliverToBoxAdapter(
                    child: NotesLibrarySectionHeader(
                      title: context.translate(
                        'notesLibrary.section.yourNotes',
                        fallback: 'Your Notes',
                      ),
                      countLabel: countLabel,
                    ),
                  ),
                ),
                Builder(
                  builder: (context) {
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

List<NoteSummaryModel> _filterNotes({
  required List<NoteSummaryModel> notes,
  required NotesLibraryFilter filter,
  required String query,
}) {
  final filteredByTab = switch (filter) {
    .all => notes,
    .recent => notes.where((note) => note.isRecent).toList(),
    .bySeries => notes,
    .byYear => notes,
  };

  final matchingQuery = query.trim().isEmpty
      ? filteredByTab
      : filteredByTab.where((note) => note.matchesQuery(query)).toList();

  final indexed = [
    for (var i = 0; i < matchingQuery.length; i++)
      (index: i, note: matchingQuery[i]),
  ]..sort(_compareByDateDescending);

  return [for (final entry in indexed) entry.note];
}

int _compareByDateDescending(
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

DateTime? _parseNoteDate(String dateLabel) {
  try {
    return DateFormat('MMM d, y').parseLoose(dateLabel);
  } on FormatException {
    return null;
  }
}

List<_LibraryListItem> _buildListItems({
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

List<_LibraryListItem> _buildGroupedItems({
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

String? _extractYear(String dateLabel) {
  final match = RegExp(r'\b(\d{4})\b').firstMatch(dateLabel);
  return match?.group(1);
}

int _resolveDisplayedCount({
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
    return kDefaultTotalNotesCount;
  }

  return sourceNotes.length;
}
