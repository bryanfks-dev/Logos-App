import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

class SyncSettingsStatusCard extends StatelessWidget {
  const new({
    required this.isSynced,
    required this.isSyncing,
    required this.hasSyncedManually,
    required this.onPressedSyncNow,
    super.key,
  });

  final bool isSynced;
  final bool isSyncing;
  final bool hasSyncedManually;
  final VoidCallback onPressedSyncNow;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final statusLabel = _resolveStatusLabel(context);
    final statusColor = _resolveStatusColor(theme);
    final serverLabel = context.translate(
      'syncSettings.status.localServer',
      fallback: 'Local Server',
    );
    final connectionLabel = context.translate(
      isSynced
          ? 'syncSettings.status.connection'
          : 'syncSettings.status.connectionOffline',
      fallback: isSynced
          ? 'Home server · VPN connected'
          : 'Home server · Offline',
    );
    final lastSyncedLabel = context.translate(
      hasSyncedManually
          ? 'syncSettings.status.lastSyncedJustNow'
          : 'syncSettings.status.lastSynced',
      fallback: hasSyncedManually
          ? 'Last synced just now'
          : 'Last synced today at 9:40 AM',
    );
    final syncButtonLabel = context.translate(
      isSyncing ? 'syncSettings.status.syncing' : 'syncSettings.status.syncNow',
      fallback: isSyncing ? 'Syncing...' : 'Sync Now',
    );
    final buttonForeground = isSyncing
        ? theme.colors.disable(theme.colors.primaryForeground)
        : theme.colors.primaryForeground;

    return FCard(
      builder: (context, style, child) =>
          Padding(padding: style.padding, child: child),
      child: Column(
        crossAxisAlignment: .start,
        spacing: Spacing.md,
        children: [
          Column(
            crossAxisAlignment: .start,
            spacing: Spacing.sm,
            children: [
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: .spaceBetween,
                  crossAxisAlignment: .center,
                  spacing: Spacing.sm,
                  runSpacing: Spacing.xs2,
                  children: [
                    FBadge(
                      variant: .secondary,
                      style: .delta(
                        decoration: .shapeDelta(
                          shape: RoundedSuperellipseBorder(
                            side: BorderSide(
                              color: theme.colors.border,
                              width: theme.style.borderWidth,
                            ),
                            borderRadius: theme.style.borderRadius.pill,
                          ),
                          color: theme.colors.secondary,
                        ),
                        padding: const .value(
                          .symmetric(
                            horizontal: Spacing.md,
                            vertical: Spacing.xs,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        spacing: Spacing.xs,
                        children: [
                          Container(
                            width: Spacing.sm,
                            height: Spacing.sm,
                            decoration: BoxDecoration(
                              shape: .circle,
                              color: statusColor,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              statusLabel,
                              style: theme.typography.display.sm.copyWith(
                                color: theme.colors.foreground,
                                fontWeight: .w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    FBadge(
                      variant: .secondary,
                      style: .delta(
                        decoration: .shapeDelta(
                          shape: RoundedSuperellipseBorder(
                            borderRadius: theme.style.borderRadius.sm,
                          ),
                          color: theme.colors.muted,
                        ),
                        padding: const .value(
                          .symmetric(
                            horizontal: Spacing.sm,
                            vertical: Spacing.xs2,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: .min,
                        spacing: Spacing.xs2,
                        children: [
                          Icon(
                            FLucideIcons.server,
                            size: theme.typography.body.xs3.fontSize,
                            color: theme.colors.mutedForeground,
                          ),
                          Flexible(
                            child: Text(
                              serverLabel,
                              maxLines: 1,
                              overflow: .ellipsis,
                              style: theme.typography.body.xs2.copyWith(
                                color: theme.colors.mutedForeground,
                                fontWeight: .w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: .start,
                spacing: Spacing.xs2,
                children: [
                  Row(
                    spacing: Spacing.xs,
                    children: [
                      Icon(
                        isSynced ? FLucideIcons.wifi : FLucideIcons.cloudOff,
                        size: theme.typography.body.xs.fontSize,
                        color: isSynced
                            ? theme.colors.primary
                            : theme.colors.destructive,
                      ),
                      Expanded(
                        child: Text(
                          connectionLabel,
                          style: theme.typography.body.xs.copyWith(
                            color: theme.colors.foreground,
                            fontWeight: .w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    lastSyncedLabel,
                    style: theme.typography.body.xs2.copyWith(
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ],
          ),
          FButton(
            prefix: Icon(FLucideIcons.refreshCw, color: buttonForeground),
            onPress: isSyncing ? null : onPressedSyncNow,
            child: Flexible(
              child: Text(
                syncButtonLabel,
                textAlign: .center,
                style: theme.typography.body.sm.copyWith(
                  color: buttonForeground,
                  fontWeight: .w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _resolveStatusColor(FThemeData theme) {
    if (isSyncing) {
      return theme.colors.primary;
    }

    if (isSynced) {
      return theme.colors.app.success;
    }

    return theme.colors.destructive;
  }

  String _resolveStatusLabel(BuildContext context) {
    if (isSyncing) {
      return context.translate(
        'syncSettings.status.syncing',
        fallback: 'Syncing...',
      );
    }

    if (isSynced) {
      return context.translate(
        'syncSettings.status.upToDate',
        fallback: 'Up to Date',
      );
    }

    return context.translate(
      'syncSettings.status.offline',
      fallback: 'Offline',
    );
  }
}
