import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';

class NotesLibraryNewNoteButton extends StatelessWidget {
  const new({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FButton(
      mainAxisSize: .min,
      style: .delta(
        decoration: .delta([
          .all(
            .shapeDelta(
              shape: RoundedSuperellipseBorder(
                borderRadius: theme.style.borderRadius.pill,
              ),
              shadows: theme.style.shadow,
            ),
          ),
        ]),
      ),
      prefix: Icon(FLucideIcons.plus, color: theme.colors.primaryForeground),
      onPress: onPressed,
      child: Text(
        context.translate('notesLibrary.actions.newNote', fallback: 'New Note'),
        style: theme.typography.body.sm.copyWith(
          color: theme.colors.primaryForeground,
        ),
      ),
    );
  }
}
