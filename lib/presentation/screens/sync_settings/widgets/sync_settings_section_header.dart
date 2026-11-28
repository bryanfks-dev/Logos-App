import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/theme/spacing.dart';

class SyncSettingsSectionHeader extends StatelessWidget {
  const new({required this.title, this.trailing, super.key});

  final String title;
  final Widget? trailing;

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
            style: theme.typography.body.xs.copyWith(
              color: theme.colors.mutedForeground,
              fontWeight: .w600,
            ),
          ),
        ),
        Builder(
          builder: (context) {
            final trailingWidget = trailing;
            if (trailingWidget == null) {
              return const SizedBox.shrink();
            }

            return trailingWidget;
          },
        ),
      ],
    );
  }
}

class SyncSettingsLeadingIcon extends StatelessWidget {
  const new({required this.icon, super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Container(
      width: Spacing.xl + Spacing.md,
      height: Spacing.xl + Spacing.md,
      decoration: ShapeDecoration(
        shape: RoundedSuperellipseBorder(
          borderRadius: theme.style.borderRadius.md,
        ),
        color: theme.colors.secondary,
      ),
      alignment: .center,
      child: Icon(
        icon,
        size: theme.typography.body.md.fontSize,
        color: theme.colors.primary,
      ),
    );
  }
}
