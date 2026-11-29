import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

class NotesLibraryHeader extends StatelessWidget {
  const new({
    required this.isSynced,
    required this.onPressedSettings,
    super.key,
  });

  final bool isSynced;
  final VoidCallback onPressedSettings;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final settingsLabel = context.translate(
      'notesLibrary.header.openSettings',
      fallback: 'Sync & Settings',
    );

    return FHeader(
      style: .delta(
        actionStyle: .delta(
          padding: const .value(.all(Spacing.md + Spacing.xs3)),
          iconStyle: .delta([
            .all(.delta(size: theme.typography.body.lg.fontSize)),
          ]),
        ),
      ),
      title: Text(
        context
            .translate('notesLibrary.header.title', fallback: 'Logos')
            .toLowerCase(),
        style: theme.typography.display.xl2.copyWith(
          color: theme.colors.foreground,
          fontFamily: kBrandFontFamily,
          fontWeight: kBrandWordmarkWeight,
          letterSpacing: kBrandWordmarkLetterSpacing,
        ),
      ),
      suffixes: [
        NotesLibrarySyncBadge(isSynced: isSynced),
        FHeaderAction(
          icon: Icon(FLucideIcons.settings, color: theme.colors.foreground),
          onPress: onPressedSettings,
          semanticsLabel: settingsLabel,
          semanticsTooltip: settingsLabel,
        ),
      ],
    );
  }
}

class NotesLibrarySyncBadge extends StatelessWidget {
  const new({required this.isSynced, super.key});

  final bool isSynced;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final label = context.translate(
      isSynced ? 'notesLibrary.header.synced' : 'notesLibrary.header.offline',
      fallback: isSynced ? 'Synced' : 'Offline',
    );
    final iconData = isSynced ? FLucideIcons.cloudCheck : FLucideIcons.cloudOff;
    final iconColor = isSynced
        ? theme.colors.primary
        : theme.colors.destructive;

    return DecoratedBox(
      decoration: isSynced
          ? const BoxDecoration()
          : ShapeDecoration(
              shape: RoundedSuperellipseBorder(
                borderRadius: theme.style.borderRadius.md,
              ),
              color: theme.colors.destructive.withValues(alpha: 0.12),
            ),
      child: Padding(
        padding: const .symmetric(horizontal: Spacing.sm, vertical: Spacing.xs),
        child: Row(
          mainAxisSize: .min,
          spacing: Spacing.xs,
          children: [
            Icon(
              iconData,
              size: theme.typography.body.sm.fontSize,
              color: iconColor,
            ),
            Text(
              label,
              style: theme.typography.body.xs2.copyWith(
                color: theme.colors.foreground,
                fontWeight: isSynced ? .w500 : .w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
