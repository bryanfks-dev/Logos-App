import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/enums/search_result_filter.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibrarySearchFilterTabs extends StatelessWidget {
  const new({
    required this.selectedFilter,
    required this.onPressedFilter,
    super.key,
  });

  final SearchResultFilter selectedFilter;
  final void Function({required SearchResultFilter filter}) onPressedFilter;

  @override
  Widget build(BuildContext context) {
    void handleOnPressed(SearchResultFilter filter) {
      onPressedFilter(filter: filter);
    }

    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      child: Row(
        spacing: Spacing.sm,
        children: [
          for (final filter in SearchResultFilter.values)
            _SearchFilterTab(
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

class _SearchFilterTab extends StatelessWidget {
  const new({
    required this.filter,
    required this.isSelected,
    required this.onPressed,
    super.key,
  });

  final SearchResultFilter filter;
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
