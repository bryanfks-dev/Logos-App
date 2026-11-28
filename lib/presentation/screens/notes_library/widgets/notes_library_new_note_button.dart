import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

class NotesLibraryNewNoteButton extends StatelessWidget {
  const new({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FButton(
      size: .lg,
      mainAxisSize: .min,
      style: .delta(
        decoration: .delta([
          .all(
            .shapeDelta(
              shape: RoundedSuperellipseBorder(
                borderRadius: theme.style.borderRadius.pill,
              ),
              shadows: theme.style.floatingShadow,
            ),
          ),
        ]),
        contentStyle: const .delta(
          padding: .value(
            .symmetric(horizontal: Spacing.lg, vertical: Spacing.md),
          ),
          spacing: Spacing.sm,
        ),
      ),
      prefix: Icon(
        FLucideIcons.squarePen,
        size: theme.typography.body.md.fontSize,
        color: theme.colors.primaryForeground,
      ),
      onPress: onPressed,
      child: Flexible(
        child: Text(
          context.translate(
            'notesLibrary.actions.newNote',
            fallback: 'New Note',
          ),
          maxLines: 1,
          overflow: .ellipsis,
          style: theme.typography.body.sm.copyWith(
            color: theme.colors.primaryForeground,
            fontWeight: .w600,
          ),
        ),
      ),
    );
  }
}
