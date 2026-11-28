import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/search_result_model.dart';
import 'package:logos/presentation/screens/notes_library/widgets/notes_library_note_card.dart';
import 'package:logos/presentation/screens/notes_library/widgets/search_highlighted_text.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibrarySearchResultCard extends StatelessWidget {
  const new({
    required this.result,
    required this.query,
    required this.onPressed,
    super.key,
  });

  final SearchResultModel result;
  final String query;
  final VoidCallback onPressed;

  String _formatMetadata() {
    final parts = <String>[];
    final date = result.dateLabel?.trim();
    if (date != null && date.isNotEmpty) {
      parts.add(date);
    }
    final speaker = result.speaker?.trim();
    if (speaker != null && speaker.isNotEmpty) {
      parts.add(speaker);
    }
    return parts.join(' · ');
  }

  List<String> _resolveScriptureReferences() {
    if (result.scriptureReferences.isNotEmpty) {
      return result.scriptureReferences;
    }
    final single = result.scriptureReference?.trim();
    if (single != null && single.isNotEmpty) {
      return [single];
    }
    return const [];
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final metadataText = _formatMetadata();
    final sourceLabel = context.translate(
      result.source.translationKey,
      fallback: result.source.label,
    );
    final references = _resolveScriptureReferences();

    void handleOnPressed() {
      onPressed();
    }

    return FTappable(
      onPress: handleOnPressed,
      semanticsLabel: result.title,
      child: FCard(
        builder: (context, style, child) =>
            Padding(padding: style.padding, child: child),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            NoteSeriesCategoryBadges(
              series: result.series,
              category: result.category,
            ),
            Row(
              crossAxisAlignment: .start,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: _SearchResultTitleRow(
                    title: result.title,
                    query: query,
                    isRecent: result.isRecent,
                  ),
                ),
                Padding(
                  padding: const .only(top: Spacing.xs3),
                  child: Icon(
                    FLucideIcons.chevronRight,
                    size: theme.typography.body.md.fontSize,
                    color: theme.colors.mutedForeground,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const .only(top: Spacing.sm),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        if (metadataText.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        return Text(
                          metadataText,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.typography.body.xs2.copyWith(
                            color: theme.colors.mutedForeground,
                            fontWeight: .w500,
                          ),
                        );
                      },
                    ),
                  ),
                  Text(
                    sourceLabel,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: theme.typography.body.xs2.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: .w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
            Builder(
              builder: (context) {
                if (result.matchedContent.trim().isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const .only(top: Spacing.md),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: theme.colors.muted,
                      borderRadius: theme.style.borderRadius.sm,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: const .all(Spacing.md),
                        child: SearchHighlightedText(
                          text: result.matchedContent,
                          query: query,
                          maxLines: 3,
                          overflow: .ellipsis,
                          style: theme.typography.body.xs.copyWith(
                            color: theme.colors.foreground,
                            height: 1.45,
                            fontStyle: result.source == .verse
                                ? .italic
                                : .normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            NoteScriptureTags(references: references),
          ],
        ),
      ),
    );
  }
}

class _SearchResultTitleRow extends StatelessWidget {
  const new({required this.title, required this.query, required this.isRecent});

  final String title;
  final String query;
  final bool isRecent;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final titleText = SearchHighlightedText(
      text: title,
      query: query,
      maxLines: 2,
      overflow: .ellipsis,
      style: theme.typography.display.md.copyWith(
        color: theme.colors.foreground,
        fontWeight: .w600,
        height: 1.3,
      ),
    );

    if (!isRecent) {
      return titleText;
    }

    return Row(
      crossAxisAlignment: .start,
      spacing: Spacing.sm,
      children: [
        Padding(
          padding: const .only(top: Spacing.sm),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: .circle,
              color: theme.colors.primary,
            ),
            child: const SizedBox.square(dimension: Spacing.sm),
          ),
        ),
        Expanded(child: titleText),
      ],
    );
  }
}
