import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/enums/notes_library_filter.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibraryFilterTabs extends StatelessWidget {
  const new({
    required this.selectedFilter,
    required this.onPressedFilter,
    super.key,
  });

  final NotesLibraryFilter selectedFilter;
  final void Function({required NotesLibraryFilter filter}) onPressedFilter;

  @override
  Widget build(BuildContext context) {
    void handleOnPressed(NotesLibraryFilter filter) {
      onPressedFilter(filter: filter);
    }

    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      child: Row(
        spacing: Spacing.sm,
        children: [
          for (final filter in NotesLibraryFilter.values)
            _NotesLibraryFilterTab(
              key: ValueKey(filter),
              filter: filter,
              isSelected: selectedFilter == filter,
              onPressed: () => handleOnPressed(filter),
            ),
        ],
      ),
    );
  }
}

class _NotesLibraryFilterTab extends StatelessWidget {
  const new({
    required this.filter,
    required this.isSelected,
    required this.onPressed,
    super.key,
  });

  final NotesLibraryFilter filter;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final label = context.translate(
      filter.translationKey,
      fallback: filter.label,
    );

    void handleOnPressed() {
      onPressed();
    }

    return FButton(
      mainAxisSize: .min,
      size: .sm,
      variant: isSelected ? .primary : .outline,
      style: .delta(
        decoration: .delta([
          .all(
            .shapeDelta(
              shape: RoundedSuperellipseBorder(
                side: isSelected
                    ? .none
                    : BorderSide(
                        color: theme.colors.border,
                        width: theme.style.borderWidth,
                      ),
                borderRadius: theme.style.borderRadius.pill,
              ),
            ),
          ),
        ]),
      ),
      onPress: handleOnPressed,
      child: Text(
        label,
        style: theme.typography.body.xs.copyWith(
          fontWeight: isSelected ? .w600 : .w500,
          color: isSelected
              ? theme.colors.primaryForeground
              : theme.colors.mutedForeground,
        ),
      ),
    );
  }
}
