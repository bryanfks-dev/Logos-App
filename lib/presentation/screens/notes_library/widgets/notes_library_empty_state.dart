import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibraryEmptyState extends StatelessWidget {
  const new({
    this.hasActiveFilters = false,
    this.onPressedResetFilters,
    this.onPressedNewNote,
    super.key,
  });

  final bool hasActiveFilters;
  final VoidCallback? onPressedResetFilters;
  final VoidCallback? onPressedNewNote;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final title = hasActiveFilters
        ? context.translate(
            'notesLibrary.empty.title',
            fallback: 'No Matching Notes',
          )
        : context.translate(
            'notesLibrary.empty.libraryTitle',
            fallback: 'No Sermon Notes Yet',
          );
    final subtitle = hasActiveFilters
        ? context.translate(
            'notesLibrary.empty.subtitle',
            fallback: 'Try another search term or switch filters.',
          )
        : context.translate(
            'notesLibrary.empty.librarySubtitle',
            fallback:
                'Capture your first sermon note with scripture references '
                'and key takeaways.',
          );
    final iconData = hasActiveFilters
        ? FLucideIcons.searchX
        : FLucideIcons.notebookPen;

    return Center(
      child: Padding(
        padding: const .symmetric(vertical: Spacing.xl),
        child: FCard(
          builder: (context, style, child) =>
              Padding(padding: style.padding, child: child),
          child: Column(
            mainAxisSize: .min,
            spacing: Spacing.md,
            children: [
              Container(
                width: Spacing.xl * 2,
                height: Spacing.xl * 2,
                decoration: BoxDecoration(
                  shape: .circle,
                  color: theme.colors.secondary,
                ),
                alignment: .center,
                child: Icon(
                  iconData,
                  size: theme.typography.display.lg.fontSize,
                  color: theme.colors.primary,
                ),
              ),
              Column(
                mainAxisSize: .min,
                spacing: Spacing.xs2,
                children: [
                  Text(
                    title,
                    textAlign: .center,
                    style: theme.typography.display.sm.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: .w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    textAlign: .center,
                    style: theme.typography.body.xs.copyWith(
                      color: theme.colors.mutedForeground,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
              _EmptyStateAction(
                hasActiveFilters: hasActiveFilters,
                onPressedResetFilters: onPressedResetFilters,
                onPressedNewNote: onPressedNewNote,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyStateAction extends StatelessWidget {
  const new({
    required this.hasActiveFilters,
    required this.onPressedResetFilters,
    required this.onPressedNewNote,
  });

  final bool hasActiveFilters;
  final VoidCallback? onPressedResetFilters;
  final VoidCallback? onPressedNewNote;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Builder(
      builder: (context) {
        final resetCallback = onPressedResetFilters;
        if (hasActiveFilters && resetCallback != null) {
          return FButton(
            mainAxisSize: .min,
            size: .sm,
            variant: .outline,
            prefix: Icon(
              FLucideIcons.rotateCcw,
              color: theme.colors.secondaryForeground,
            ),
            onPress: resetCallback,
            child: Text(
              context.translate(
                'notesLibrary.filters.reset',
                fallback: 'Reset filters',
              ),
              style: theme.typography.body.xs.copyWith(
                color: theme.colors.foreground,
                fontWeight: .w600,
              ),
            ),
          );
        }

        final newNoteCallback = onPressedNewNote;
        if (!hasActiveFilters && newNoteCallback != null) {
          return FButton(
            mainAxisSize: .min,
            size: .sm,
            prefix: Icon(
              FLucideIcons.plus,
              color: theme.colors.primaryForeground,
            ),
            onPress: newNoteCallback,
            child: Text(
              context.translate(
                'notesLibrary.actions.newNote',
                fallback: 'New Note',
              ),
              style: theme.typography.body.xs.copyWith(
                color: theme.colors.primaryForeground,
                fontWeight: .w600,
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
