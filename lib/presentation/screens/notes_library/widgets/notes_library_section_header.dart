import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NotesLibrarySectionHeader extends StatelessWidget {
  const new({required this.title, required this.countLabel, super.key});

  final String title;
  final String countLabel;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Row(
      mainAxisAlignment: .spaceBetween,
      spacing: Spacing.sm,
      children: [
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: .ellipsis,
            style: theme.typography.body.sm.copyWith(
              color: theme.colors.foreground,
              fontWeight: .w600,
            ),
          ),
        ),
        Text(
          countLabel,
          style: theme.typography.body.xs2.copyWith(
            color: theme.colors.mutedForeground,
          ),
        ),
      ],
    );
  }
}
