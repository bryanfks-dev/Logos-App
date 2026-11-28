import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibraryNoteCard extends StatelessWidget {
  const new({required this.note, required this.onPressed, super.key});

  final NoteSummaryModel note;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    void handleOnPressed() {
      onPressed();
    }

    return FTappable(
      onPress: handleOnPressed,
      semanticsLabel: note.title,
      child: FCard(
        builder: (context, style, child) =>
            Padding(padding: style.padding, child: child),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            NoteSeriesCategoryBadges(
              series: note.series,
              category: note.category,
            ),
            Row(
              crossAxisAlignment: .start,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: _NoteTitleRow(
                    title: note.title,
                    isRecent: note.isRecent,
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
              child: _NoteMetadataRow(
                dateLabel: note.dateLabel,
                speaker: note.speaker,
              ),
            ),
            _NoteExcerpt(excerpt: note.excerpt),
            NoteScriptureTags(references: note.scriptureReferences),
          ],
        ),
      ),
    );
  }
}

class _NoteTitleRow extends StatelessWidget {
  const new({required this.title, required this.isRecent});

  final String title;
  final bool isRecent;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final titleText = Text(
      title,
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

class NoteSeriesCategoryBadges extends StatelessWidget {
  const new({this.series, this.category, super.key});

  final String? series;
  final String? category;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Builder(
      builder: (context) {
        final seriesText = series?.trim();
        final categoryText = category?.trim();
        final hasSeries = seriesText != null && seriesText.isNotEmpty;
        final hasCategory = categoryText != null && categoryText.isNotEmpty;

        if (!hasSeries && !hasCategory) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const .only(bottom: Spacing.sm),
          child: Wrap(
            spacing: Spacing.md,
            runSpacing: Spacing.xs2,
            crossAxisAlignment: .center,
            children: [
              if (hasSeries)
                Row(
                  mainAxisSize: .min,
                  spacing: Spacing.xs2,
                  children: [
                    Icon(
                      FLucideIcons.layers,
                      size: theme.typography.body.xs2.fontSize,
                      color: theme.colors.primary,
                    ),
                    Text(
                      seriesText,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: theme.typography.body.xs2.copyWith(
                        color: theme.colors.primary,
                        fontWeight: .w600,
                      ),
                    ),
                  ],
                ),
              if (hasCategory)
                Row(
                  mainAxisSize: .min,
                  spacing: Spacing.xs2,
                  children: [
                    Icon(
                      FLucideIcons.folder,
                      size: theme.typography.body.xs2.fontSize,
                      color: theme.colors.mutedForeground,
                    ),
                    Text(
                      categoryText,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: theme.typography.body.xs2.copyWith(
                        color: theme.colors.mutedForeground,
                        fontWeight: .w600,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _NoteMetadataRow extends StatelessWidget {
  const new({required this.dateLabel, required this.speaker});

  final String dateLabel;
  final String speaker;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Text(
      '$dateLabel · $speaker',
      maxLines: 1,
      overflow: .ellipsis,
      style: theme.typography.body.xs2.copyWith(
        color: theme.colors.mutedForeground,
        fontWeight: .w500,
      ),
    );
  }
}

class _NoteExcerpt extends StatelessWidget {
  const new({required this.excerpt});

  final String excerpt;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Builder(
      builder: (context) {
        final normalized = excerpt.replaceAll(RegExp(r'\s+'), ' ').trim();
        if (normalized.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const .only(top: Spacing.md),
          child: Text(
            normalized,
            maxLines: 2,
            overflow: .ellipsis,
            style: theme.typography.body.xs.copyWith(
              color: theme.colors.foreground,
              height: 1.45,
            ),
          ),
        );
      },
    );
  }
}

class NoteScriptureTags extends StatelessWidget {
  const new({required this.references, super.key});

  final List<String> references;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Builder(
      builder: (context) {
        if (references.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const .only(top: Spacing.lg),
          child: Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.xs,
            children: [
              for (final reference in references)
                FBadge(
                  key: ValueKey(reference),
                  variant: .secondary,
                  style: .delta(
                    decoration: .shapeDelta(
                      shape: RoundedSuperellipseBorder(
                        side: BorderSide(
                          color: theme.colors.border,
                          width: theme.style.borderWidth,
                        ),
                        borderRadius: theme.style.borderRadius.sm,
                      ),
                      color: theme.colors.secondary,
                    ),
                    labelTextStyle: .delta(color: theme.colors.foreground),
                    padding: const .value(
                      .symmetric(horizontal: Spacing.sm, vertical: Spacing.xs2),
                    ),
                  ),
                  child: Text(
                    reference,
                    style: theme.typography.body.xs2.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: .w500,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
