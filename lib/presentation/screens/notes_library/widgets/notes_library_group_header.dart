import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibraryGroupHeader extends StatelessWidget {
  const new({
    required this.title,
    required this.countLabel,
    required this.icon,
    super.key,
  });

  final String title;
  final String countLabel;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Padding(
      padding: const .only(top: Spacing.sm, bottom: Spacing.sm),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        spacing: Spacing.sm,
        children: [
          Expanded(
            child: Row(
              spacing: Spacing.xs,
              children: [
                Icon(
                  icon,
                  size: theme.typography.body.sm.fontSize,
                  color: theme.colors.primary,
                ),
                Flexible(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: theme.typography.display.xs.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            countLabel,
            style: theme.typography.body.xs2.copyWith(
              color: theme.colors.mutedForeground,
              fontWeight: .w500,
            ),
          ),
        ],
      ),
    );
  }
}
