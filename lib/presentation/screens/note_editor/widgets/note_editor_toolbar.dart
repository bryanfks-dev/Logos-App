import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NoteEditorToolbar extends StatelessWidget {
  const new({
    required this.onPressedInsertVerse,
    required this.onPressedHeading,
    required this.onPressedBulletList,
    required this.onPressedQuote,
    required this.onPressedBold,
    required this.onPressedItalic,
    super.key,
  });

  final VoidCallback onPressedInsertVerse;
  final VoidCallback onPressedHeading;
  final VoidCallback onPressedBulletList;
  final VoidCallback onPressedQuote;
  final VoidCallback onPressedBold;
  final VoidCallback onPressedItalic;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Container(
      padding: const .all(Spacing.md),
      decoration: BoxDecoration(
        color: theme.colors.card,
        borderRadius: theme.style.borderRadius.lg,
        border: .all(
          color: theme.colors.border,
          width: theme.style.borderWidth,
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: .horizontal,
        child: Row(
          spacing: Spacing.xs,
          children: [
            FButton(
              size: .sm,
              mainAxisSize: .min,
              prefix: Icon(
                FLucideIcons.plus,
                size: theme.typography.body.xs.fontSize,
                color: theme.colors.primaryForeground,
              ),
              onPress: onPressedInsertVerse,
              child: Text(
                context.translate(
                  'noteEditor.toolbar.insertVerse',
                  fallback: 'Insert Verse',
                ),
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.primaryForeground,
                  fontWeight: .w600,
                ),
              ),
            ),
            _ToolbarIconButton(
              icon: FLucideIcons.heading1,
              semanticLabel: context.translate(
                'noteEditor.toolbar.heading',
                fallback: 'Heading',
              ),
              onPressed: onPressedHeading,
            ),
            _ToolbarIconButton(
              icon: FLucideIcons.list,
              semanticLabel: context.translate(
                'noteEditor.toolbar.bulletList',
                fallback: 'Bullet List',
              ),
              onPressed: onPressedBulletList,
            ),
            _ToolbarIconButton(
              icon: FLucideIcons.quote,
              semanticLabel: context.translate(
                'noteEditor.toolbar.quote',
                fallback: 'Quote',
              ),
              onPressed: onPressedQuote,
            ),
            _ToolbarIconButton(
              icon: FLucideIcons.bold,
              semanticLabel: context.translate(
                'noteEditor.toolbar.bold',
                fallback: 'Bold',
              ),
              onPressed: onPressedBold,
            ),
            _ToolbarIconButton(
              icon: FLucideIcons.italic,
              semanticLabel: context.translate(
                'noteEditor.toolbar.italic',
                fallback: 'Italic',
              ),
              onPressed: onPressedItalic,
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Semantics(
      label: semanticLabel,
      button: true,
      child: FTappable(
        onPress: onPressed,
        child: Padding(
          padding: const .all(Spacing.sm),
          child: Icon(
            icon,
            size: theme.typography.body.md.fontSize,
            color: theme.colors.foreground,
          ),
        ),
      ),
    );
  }
}
