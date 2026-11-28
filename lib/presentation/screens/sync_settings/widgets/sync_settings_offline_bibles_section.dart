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
        FCard(
          builder: (context, style, child) =>
              Padding(padding: style.padding, child: child),
          child: Builder(
            builder: (context) {
              if (bibles.isEmpty) {
                return Center(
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
                );
              }

              return Column(
                crossAxisAlignment: .start,
                children: [
                  for (var index = 0; index < bibles.length; index++)
                    _OfflineBibleListItem(
                      key: ValueKey(bibles[index].code),
                      bible: bibles[index],
                      showDivider: index > 0,
                      onPressed: onPressedBible == null
                          ? null
                          : () => onPressedBible?.call(bible: bibles[index]),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _OfflineBibleListItem extends StatelessWidget {
  const new({
    required this.bible,
    required this.showDivider,
    this.onPressed,
    super.key,
  });

  final OfflineBibleModel bible;
  final bool showDivider;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Builder(
          builder: (context) {
            if (!showDivider) {
              return const SizedBox.shrink();
            }

            return const FDivider(
              style: .delta(padding: .value(.symmetric(vertical: Spacing.md))),
            );
          },
        ),
        _OfflineBibleRow(bible: bible, onPressed: onPressed),
      ],
    );
  }
}

class _OfflineBibleRow extends StatelessWidget {
  const new({required this.bible, this.onPressed});

  final OfflineBibleModel bible;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final statusKey = bible.isDownloaded
        ? 'syncSettings.offlineBibles.downloadedSubtitle'
        : 'syncSettings.offlineBibles.notDownloadedSubtitle';
    final statusFallback = bible.isDownloaded
        ? '${bible.sizeLabel} · Downloaded'
        : '${bible.sizeLabel} · Not downloaded';
    final subtitle = context.translate(
      statusKey,
      fallback: statusFallback,
      params: {'sizeLabel': bible.sizeLabel},
    );

    final rowContent = Row(
      spacing: Spacing.md,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: Spacing.xl + Spacing.lg,
            maxWidth: Spacing.xl * 3 + Spacing.lg,
            minHeight: Spacing.xl + Spacing.lg,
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
              color: bible.isDownloaded
                  ? theme.colors.secondary
                  : theme.colors.muted,
            ),
            child: Center(
              child: Padding(
                padding: const .symmetric(horizontal: Spacing.sm),
                child: Text(
                  bible.code,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: theme.typography.body.xs.copyWith(
                    color: bible.isDownloaded
                        ? theme.colors.foreground
                        : theme.colors.mutedForeground,
                    fontWeight: .w600,
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            spacing: Spacing.xs3,
            children: [
              Text(
                bible.name,
                style: theme.typography.body.sm.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: .w500,
                ),
              ),
              Text(
                subtitle,
                style: theme.typography.body.xs2.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: Spacing.xl + Spacing.xs2,
          height: Spacing.xl + Spacing.xs2,
          decoration: BoxDecoration(
            shape: .circle,
            color: bible.isDownloaded
                ? theme.colors.secondary
                : theme.colors.muted,
          ),
          alignment: .center,
          child: Icon(
            bible.isDownloaded ? FLucideIcons.check : FLucideIcons.cloudOff,
            size: theme.typography.body.xs.fontSize,
            color: bible.isDownloaded
                ? theme.colors.primary
                : theme.colors.mutedForeground,
          ),
        ),
      ],
    );

    if (onPressed == null) {
      return rowContent;
    }

    return FTappable(
      onPress: onPressed,
      semanticsLabel: '${bible.name} (${bible.code})',
      child: rowContent,
    );
  }
}
