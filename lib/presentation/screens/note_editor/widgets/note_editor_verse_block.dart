import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NoteEditorVerseBlock extends StatelessWidget {
  const new({
    required this.reference,
    required this.translation,
    required this.verseText,
    required this.onPressedCopy,
    required this.onPressedRemove,
    super.key,
  });

  final String reference;
  final String translation;
  final String verseText;
  final VoidCallback onPressedCopy;
  final VoidCallback onPressedRemove;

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
      child: Column(
        crossAxisAlignment: .start,
        spacing: Spacing.md,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            spacing: Spacing.sm,
            children: [
              Expanded(
                child: Text(
                  reference,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: theme.typography.body.xs.copyWith(
                    color: theme.colors.foreground,
                    fontWeight: .w600,
                  ),
                ),
              ),
              Row(
                mainAxisSize: .min,
                spacing: Spacing.xs,
                children: [
                  Text(
                    translation,
                    style: theme.typography.body.xs2.copyWith(
                      color: theme.colors.mutedForeground,
                      fontWeight: .w500,
                    ),
                  ),
                  FButton.icon(
                    variant: .ghost,
                    onPress: onPressedRemove,
                    semanticsLabel: context.translate(
                      'noteEditor.verse.remove',
                      fallback: 'Remove verse',
                    ),
                    child: Icon(
                      FLucideIcons.x,
                      size: theme.typography.body.sm.fontSize,
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            '“$verseText”',
            style: theme.typography.display.sm.copyWith(
              color: theme.colors.foreground,
              fontWeight: .w400,
            ),
          ),
          FTappable(
            onPress: onPressedCopy,
            child: Row(
              mainAxisSize: .min,
              spacing: Spacing.xs,
              children: [
                Text(
                  context.translate('noteEditor.verse.copy', fallback: 'Copy'),
                  style: theme.typography.body.xs.copyWith(
                    color: theme.colors.mutedForeground,
                    fontWeight: .w500,
                  ),
                ),
                Icon(
                  FLucideIcons.copy,
                  size: theme.typography.body.sm.fontSize,
                  color: theme.colors.mutedForeground,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
