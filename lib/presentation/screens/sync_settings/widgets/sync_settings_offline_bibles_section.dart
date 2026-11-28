import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/offline_bible_model.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_section_header.dart';
import 'package:logos/presentation/theme/spacing.dart';

class SyncSettingsOfflineBiblesSection extends StatelessWidget {
  const new({required this.bibles, this.onPressedBible, super.key});

  final List<OfflineBibleModel> bibles;
  final void Function({required OfflineBibleModel bible})? onPressedBible;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final sectionTitle = context.translate(
      'syncSettings.offlineBibles.sectionTitle',
      fallback: 'Offline Bibles',
    );

    return Column(
      crossAxisAlignment: .start,
      spacing: Spacing.sm,
      children: [
        SyncSettingsSectionHeader(title: sectionTitle),
        Builder(
          builder: (context) {
            if (bibles.isEmpty) {
              return FCard(
                builder: (context, style, child) =>
                    Padding(padding: style.padding, child: child),
                child: Center(
                  child: Padding(
                    padding: const .symmetric(vertical: Spacing.sm),
                    child: Text(
                      context.translate(
                        'syncSettings.offlineBibles.empty',
                        fallback: 'No offline Bibles available.',
                      ),
                      textAlign: .center,
                      style: theme.typography.body.xs.copyWith(
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                  ),
                ),
              );
            }

            return FTileGroup(
              physics: const NeverScrollableScrollPhysics(),
              style: .delta(
                decoration: .shapeDelta(
                  shape: RoundedSuperellipseBorder(
                    side: BorderSide(
                      color: theme.colors.border,
                      width: theme.style.borderWidth,
                    ),
                    borderRadius: theme.style.borderRadius.lg,
                  ),
                  color: theme.colors.card,
                ),
              ),
              children: [
                for (final bible in bibles)
                  FTile(
                    key: ValueKey(bible.code),
                    prefix: _OfflineBibleCodeBadge(
                      code: bible.code,
                      isDownloaded: bible.isDownloaded,
                    ),
                    title: Text(
                      bible.name,
                      style: theme.typography.body.xs.copyWith(
                        color: theme.colors.foreground,
                        fontWeight: .w600,
                      ),
                    ),
                    subtitle: Text(
                      context.translate(
                        bible.isDownloaded
                            ? 'syncSettings.offlineBibles.downloadedSubtitle'
                            : 'syncSettings.offlineBibles.notDownloadedSubtitle',
                        fallback: bible.isDownloaded
                            ? '${bible.sizeLabel} · Downloaded'
                            : '${bible.sizeLabel} · Not downloaded',
                        params: {'sizeLabel': bible.sizeLabel},
                      ),
                      style: theme.typography.body.xs2.copyWith(
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                    suffix: _OfflineBibleStatusBadge(
                      isDownloaded: bible.isDownloaded,
                    ),
                    semanticsLabel: '${bible.name} (${bible.code})',
                    onPress: onPressedBible == null
                        ? null
                        : () => onPressedBible?.call(bible: bible),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _OfflineBibleCodeBadge extends StatelessWidget {
  const new({required this.code, required this.isDownloaded});

  final String code;
  final bool isDownloaded;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: Spacing.xl + Spacing.lg,
        maxWidth: Spacing.xl + Spacing.lg + Spacing.sm,
        minHeight: Spacing.lg + Spacing.sm * 2,
      ),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(
            side: BorderSide(
              color: theme.colors.border,
              width: theme.style.borderWidth,
            ),
            borderRadius: theme.style.borderRadius.md,
          ),
          color: isDownloaded ? theme.colors.secondary : theme.colors.muted,
        ),
        child: Center(
          child: Padding(
            padding: const .symmetric(horizontal: Spacing.sm),
            child: Text(
              code,
              maxLines: 1,
              overflow: .ellipsis,
              style: theme.typography.body.xs2.copyWith(
                color: isDownloaded
                    ? theme.colors.foreground
                    : theme.colors.mutedForeground,
                fontWeight: .w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OfflineBibleStatusBadge extends StatelessWidget {
  const new({required this.isDownloaded});

  final bool isDownloaded;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Container(
      width: Spacing.xl + Spacing.xs2,
      height: Spacing.xl + Spacing.xs2,
      decoration: BoxDecoration(
        shape: .circle,
        color: isDownloaded ? theme.colors.secondary : theme.colors.muted,
      ),
      alignment: .center,
      child: Icon(
        isDownloaded ? FLucideIcons.check : FLucideIcons.cloudOff,
        size: theme.typography.body.xs.fontSize,
        color: isDownloaded
            ? theme.colors.primary
            : theme.colors.mutedForeground,
      ),
    );
  }
}
