import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibrarySearchSummaryHeader extends StatelessWidget {
  const new({required this.matchCount, required this.sermonCount, super.key});

  final int matchCount;
  final int sermonCount;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final matchesLabel = context.plural(
      'notesLibrary.searchSummary.matches',
      matchCount,
    );
    final sermonsLabel = context.plural(
      'notesLibrary.searchSummary.sermons',
      sermonCount,
    );
    final summaryText = sermonCount > 0
        ? '$matchesLabel · $sermonsLabel'
        : matchesLabel;
    final deviceLabel = context.translate(
      'notesLibrary.searchSummary.onThisDevice',
      fallback: 'On this device',
    );

    return Row(
      mainAxisAlignment: .spaceBetween,
      spacing: Spacing.md,
      children: [
        Flexible(
          child: Text(
            summaryText,
            maxLines: 1,
            overflow: .ellipsis,
            style: theme.typography.body.xs2.copyWith(
              color: theme.colors.mutedForeground,
              fontWeight: .w600,
              letterSpacing: 0.4,
            ),
          ),
        ),
        Text(
          deviceLabel,
          maxLines: 1,
          overflow: .ellipsis,
          style: theme.typography.body.xs2.copyWith(
            color: theme.colors.mutedForeground,
            fontWeight: .w500,
          ),
        ),
      ],
    );
  }
}
